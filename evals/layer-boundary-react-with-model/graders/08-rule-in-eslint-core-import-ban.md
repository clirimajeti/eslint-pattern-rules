---
type: regex
pattern: 'no-restricted-imports[\s\S]*docs/architecture\.md#rule-components-use-hooks-not-api'
target: { source: file, path: shop-web/eslint.config.js }
weight: 1
---
No architecture tool is installed and ESLint is, so archmyrules writes the model's rule with ESLint's core `no-restricted-imports`, no new dependency, its message linking the rule.

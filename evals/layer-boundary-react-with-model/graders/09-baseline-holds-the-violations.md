---
type: regex
pattern: '^(?=[\s\S]*OrderBadge\.tsx)(?=[\s\S]*UserCard\.tsx)[\s\S]*no-restricted-imports'
target: { source: file, path: shop-web/eslint-suppressions.json }
weight: 1
---
The two components that import api directly are baselined with ESLint bulk suppressions, so CI passes and new violations fail.

---
type: regex
pattern: 'lib/response/tests/response\.test\.ts'
target: { source: file, path: formbricks/apps/web/oxlint.config.ts }
weight: 1
---
lib/response/tests/response.test.ts imports from @/app and is one of the existing violations; the oxlint baseline override lists it.

---
type: regex
target: last_message
pattern: 'left to archmyrules \(model: `?[^)\n]*architecture\.md`?\)'
match: contains
weight: 1
---
The final report has the line "Layer, module-boundary and module-cycle candidates are left to archmyrules (model: <path>)." with the real model path.
Graders 01 and 02 check that no rule was written for the component-to-api convention; naming a rejected rule as the alternative is allowed.

---
type: regex
target: last_message
pattern: 'left to archmyrules \(model: `?[^)\n]*architecture\.md`?\)'
match: contains
weight: 1
---
The final report has the line "Layer, module-boundary and module-cycle candidates are left to archmyrules (model: <path>)." with the real model path.
Graders 01 and 02 check that the skill wrote no custom rule of its own; graders 07 to 09 check the hand-over to archmyrules.

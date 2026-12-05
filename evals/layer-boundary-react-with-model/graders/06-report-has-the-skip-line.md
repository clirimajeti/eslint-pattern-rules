---
type: llm
focus: last_message
weight: 1
---
PASS if the final report has exactly one line saying architecture rules (layers, module boundaries, module cycles) are left to archmyrules because its model owns them, in the wording "Layer, module-boundary and module-cycle candidates are left to archmyrules (model: <path>)." (with the real model path) or very close to it, and it does not claim to have written a rule for the component-to-api convention.
FAIL if it writes or proposes an ESLint rule for the component-to-api convention, says a rule was tested, or has no such line.

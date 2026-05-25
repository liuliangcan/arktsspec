# Classes ETS Cases

Class feature cases are grouped by expected behavior:

- `compile-pass/`: cases expected to compile and run successfully.
- `compile-fail/`: cases expected to fail compilation.
- `runtime/`: cases focused on runtime output.
- `OverrideFields/`: cases for ArkTS override field rules, including same-type same-modifier constraints, explicit initialization, accessor conflicts, and runtime reference consistency.

Current supplemental coverage focuses on static member inheritance cutoff:
static fields, static methods, and static accessors declared in a superclass are
not inherited by subclasses. Subclasses must use the superclass name explicitly,
or declare their own static member.

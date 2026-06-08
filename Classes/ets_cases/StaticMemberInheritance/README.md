# Static Member Inheritance Cases

This directory covers ArkTS class static member inheritance cutoff rules.

## Contents

- `Static_Member_Inheritance_Test_Mindmap.md`: test design mindmap.
- `Static_Member_Inheritance_Test_Design.md`: detailed test design.
- `Static_Member_Inheritance_Run_Report.md`: compile/run verification report.
- `ets_case_manifest.json`: case manifest for this subsection.
- `compile-pass/`: cases expected to compile and run successfully.
- `compile-fail/`: cases expected to fail compilation.
- `runtime/`: cases focused on runtime output.

## Rule Under Test

Static fields, static methods, and static accessors declared in a superclass are not inherited by subclasses. Subclasses must use the superclass name explicitly, or declare their own static member.

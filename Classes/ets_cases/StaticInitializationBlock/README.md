# Static Initialization Block Cases

This directory covers ArkTS class static initialization block rules.

## Contents

- `Static_Initialization_Block_Test_Mindmap.md`: test design mindmap.
- `Static_Initialization_Block_Test_Design.md`: detailed test design.
- `Static_Initialization_Block_Run_Report.md`: compile/run verification report.
- `Static_Initialization_Block_Traceability_Matrix.md`: spec rule to case traceability.
- `ets_case_manifest.json`: case manifest for this subsection.
- `compile-pass/`: cases expected to compile and run successfully.
- `compile-fail/`: cases expected to fail compilation.
- `runtime/`: cases focused on runtime semantics.
- `modules/`: helper files for cross-module link verification.
- `known-issues/`: implementation mismatches or suspected issues.

## Rule Under Test

ArkTS class body can contain a single static initialization block. The block is not a class member, is not inherited, and can initialize static fields declared in the class.

# Test Asset Templates

This directory provides reusable templates for ArkTS static specification guard work.

## Files

- `Test_Design_Template.md`: use before writing cases. It records spec version, cross-chapter rules, test points, and expected results.
- `Run_Report_Template.md`: use after WSL compile/run/link verification. It records commands, actual outputs, and `@expect-error` updates.
- `Issue_Report_Template.md`: use for implementation/spec mismatches kept under `known-issues/`.
- `Traceability_Matrix_Template.md`: use to map spec rules to cases and issue status.

## Recommended Directory Layout

```text
<FeatureName>/
├── compile-pass/
├── compile-fail/
├── runtime/
├── known-issues/
├── <FeatureName>_Test_Design.md
├── <FeatureName>_Test_Mindmap.md
├── <FeatureName>_Run_Report.md
├── <FeatureName>_Traceability_Matrix.md
└── ets_case_manifest.json
```

## Required Checks

- Record the exact spec version and source path.
- Check the primary spec chapter and related cross-chapter rules before deciding expected behavior.
- Run all positive/runtime cases in WSL.
- Fill negative `@expect-error` from actual compiler output.
- Use `arklink` for import/export, `.d.ets`, ambient, declaration-context, and cross-module scenarios.
- Move confirmed implementation mismatches to `known-issues/` with an issue report.

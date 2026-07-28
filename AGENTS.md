# Repository Guidelines

## Project Structure & Module Organization

This repository documents ArkTS static-language rules and stores conformance cases by language area. Top-level directories such as `Types/`, `Classes/`, `Expressions/`, `SEMANTICS/`, `ENUMERATIONS/`, `Generics/`, and `Namespaces_Modules/` contain Markdown design notes plus `.ets` cases. Case suites usually live under `ets_cases/<Feature>/` and are grouped as `compile-pass/`, `compile-fail/`, and `runtime/`. Keep new feature documentation close to its cases, for example `Types/ets_cases/Tuple/README.md` and related test-design or run-report files.

## Build, Test, and Development Commands

There is no single repo-wide build command. Use the feature runner nearest to the cases you changed:

- `bash Types/run_any_cases_wsl.sh`: copies Any cases into the Ark compiler WSL test tree and summarizes expected versus actual results.
- `bash Types/run_tuple_cases_wsl.sh`: runs tuple case groups.
- `bash Classes/run_type_safe_field_inheritance_cases_wsl.sh`: validates field-inheritance cases.
- `bash ENUMERATIONS/run_enum_cases_wsl.sh`: runs enum coverage.
- `bash Generics/Generic_Constraints_5_2_3/run_generic_constraints_cases_wsl.sh`: runs generic-constraint cases.

These scripts assume WSL paths such as `/home/xhl/arkcompiler/test` and invoke that tree's `run.sh`.

## Coding Style & Naming Conventions

Use ArkTS `.ets` files with explicit types and static-language-compatible syntax. Match existing case names: `<AREA>_<EXPECT>_<NNN>_<short_description>.ets`, such as `TUPLE_PASS_001_instanceof_prefix_parent_true.ets` or `EXPORT_TYPE_FAIL_001_exported_let_no_type.ets`. Prefer ASCII filenames for new cases unless extending an existing Chinese-language document set. Keep Markdown headings descriptive and align test-design names with the feature directory.

## Testing Guidelines

Place positive compile cases in `compile-pass/`, negative compiler diagnostics in `compile-fail/`, and behavioral checks in `runtime/`. Update the local `README.md`, manifest JSON, test-design, or run-report when adding or removing cases. After running a suite, inspect the generated summary TSV and resolve mismatches rather than relying only on exit status.

## Commit & Pull Request Guidelines

Recent history uses short imperative subjects, often `test: add ...` or `Add ... tests`. Keep commits focused on one language area or feature. PRs should state the spec rule covered, list changed directories, include the runner command and summary, and call out known compiler issues or intentional `compile-fail` expectations.

## Agent-Specific Instructions

Do not reorganize unrelated spec folders while adding cases. Preserve existing user-authored documents and generated reports unless the requested change requires updating them.

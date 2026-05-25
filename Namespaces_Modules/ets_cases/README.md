# Namespaces and Modules ETS Cases

The namespace and module ETS cases are split by feature for easier maintenance.

- `Export/`: cases for explicit export and no implicit export behavior.
- `ExportTypeExplicit/`: cases for explicit type constraints on exported declarations.
- `AmbientConstNoInitializer/`: cases for ambient declaration files where constants, variables, and fields must not have initializers.

Each feature directory keeps the same case grouping style:

- `compile-pass/`: cases expected to compile successfully.
- `compile-fail/`: cases expected to fail compilation.

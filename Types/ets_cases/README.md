# Types ETS Cases

The type-system ETS cases are split by feature for easier maintenance.

- `Any/`: cases for ArkTS predefined `Any` type.
- `Tuple/`: cases for tuple types and tuple `instanceof` behavior.
- `UnionNormalization/`: cases for union type normalization, including class/interface union behavior.
- `LambdaSubtypingNormalization/`: cases for lambda/function type subtyping and union normalization boundaries.

Each feature directory keeps the same case grouping style:

- `compile-pass/`: cases expected to compile and run successfully.
- `compile-fail/`: cases expected to fail compilation.
- `runtime/`: cases focused on runtime output or runtime behavior.

Use the feature-specific WSL scripts from `Types/`:

- `run_any_cases_wsl.sh`
- `run_tuple_cases_wsl.sh`

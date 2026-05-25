# ArkTS SEMANTICS ETS Cases

Directory layout:

- `compile-pass/`: cases expected to compile successfully.
- `compile-fail/`: cases expected to fail compilation.
- `runtime/`: cases expected to compile and produce the documented runtime output.
- `Overloading/`: cases for implicit overloads, explicit overload declarations, overload set formation, overload resolution, ambient overloads, and overload-related negative checks.

Current coverage focuses on overload resolution for inherited generic methods
and local `Object` methods with `null` and `undefined` arguments.

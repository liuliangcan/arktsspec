# ArkTS SEMANTICS ETS Cases

Directory layout:

- `compile-pass/`: cases expected to compile successfully.
- `compile-fail/`: cases expected to fail compilation.
- `runtime/`: cases expected to compile and produce the documented runtime output.

Current coverage focuses on overload resolution for inherited generic methods
and local `Object` methods with `null` and `undefined` arguments.

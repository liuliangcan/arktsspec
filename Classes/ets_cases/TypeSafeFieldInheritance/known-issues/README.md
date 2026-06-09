# TypeSafeFieldInheritance Known Issues

These cases reproduce implementation issues found by reviewing field inheritance PR diffs and validating with WSL.

They are intentionally kept outside `compile-pass`, `compile-fail`, and `runtime` so that normal regression validation remains stable.

Expected by spec:

- Generic base field override after concrete instantiation must behave as one overridden field.
- Explicit `override` on such field must not crash the compiler.
- Overridden field without initializer must be initialized by actually executed constructor code, not by an assignment only present in a lambda, dead branch, or unreachable code.
- A non-abstract subclass of an abstract class should implement inherited abstract fields; current implementation accepts a missing abstract field implementation and reads an implicit default value.

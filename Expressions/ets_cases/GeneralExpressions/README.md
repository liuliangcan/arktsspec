# ArkTS Expressions ETS Cases

This directory contains ETS cases derived from the local Chapter 7 expression
specification and `test_design_expressions.md`.

## Layout

- `compile-pass/`: cases expected to compile successfully. Count: 160.
- `compile-fail/`: cases expected to fail at compile time. Count: 96.
- `runtime/`: cases expected to compile successfully and exercise runtime error behavior. Count: 13.
- `ExpressionsPositive.test.ets`: combined positive test suite for test runners that use `arktest`.
- `ets_case_manifest.json`: machine-readable case list grouped by expected result.

## Coverage

- Operator precedence and associativity.
- Expression evaluation order, including short-circuit behavior.
- Literals: numeric, string, boolean, `null`, and `undefined`.
- Array literals, tuple literals, `FixedArray`, `ValueArray`, readonly arrays, and union contexts.
- Object literals for class, interface, `Record`, and union contexts.
- Spread expressions for arrays, tuples, and call arguments.
- Field access, method calls, function calls, lambdas, and generic calls.
- Indexing expressions for arrays, strings, records, and safe indexing.
- `instanceof`, cast expressions, `typeof`, ensure-not-nullish, and nullish coalescing.
- Unary, binary arithmetic, bitwise, relational, equality, logical, assignment, ternary, constant, and string interpolation expressions.
- Runtime behavior for array out-of-bounds, negative indexing, out-of-bounds assignment, empty array indexing, integer division/remainder by zero, runtime cast failure, and nullish `!`.
- Additional boundary coverage for parenthesized nullish coalescing with logical operators, `this?.` and `super?.` compile-time errors, generic `instanceof` erasure, lambda creation/evaluation, string index integer subtypes, and string indexing `RangeError`.
- Expanded expression-order and lvalue coverage for function/method/constructor calls, indexing, array assignment, safe method argument skipping, `Record` indexing, lambda block/nested forms, increment result values, and invalid assignment targets.

## Notes

- Compile-fail cases use `// @expect-error` comments to document the expected reason.
- Runtime cases catch the expected error and print a stable marker.
- Array indexing with an index less than zero or greater than or equal to `length` is expected to throw `RangeError` according to `spec/expressions.md`.

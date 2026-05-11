# ArkTS 5.2.3 Implicit Generic Instantiations Test Case Catalog

## Scope

- Spec chapter: `5.2.3 Implicit Generic Instantiations`
- Primary source:
  - `C:\Users\Administrator\.codex\skills\arkts-static-spec\spec\generics.md`
- Supporting dependent rules:
  - `Type Inference`
  - `Assignability`
  - `Type Parameter Default`

## Coverage Goals

1. Verify implicit generic instantiation applies to generic functions and methods.
2. Verify type arguments are inferred from context when omitted.
3. Verify compile-time error when type arguments cannot be inferred.
4. Verify method type parameter defaults can fall back to enclosing generic type arguments.
5. Verify explicit instantiation overrides implicit inference/default behavior.

## Test Groups

### A. Compile-Pass

#### IGI_PASS_001_basic_function_infer_same_args

- Intent:
  - infer one type parameter from two same-typed arguments
- Pattern:
```ts
function foo<G>(x: G, y: G) {}
foo(new Object(), new Object())
```
- Expected:
  - compile pass
  - `G` inferred from argument type

#### IGI_PASS_002_infer_arg_and_callback_return

- Intent:
  - infer `P` from ordinary argument and `R` from callback return
- Pattern:
```ts
function process<P, R>(arg: P, cb?: (p: P) => R): P | R {
  return cb != undefined ? cb(arg) : arg
}
process(123, () => {})
```
- Expected:
  - compile pass
  - `P = int`
  - `R = void`

#### IGI_PASS_003_infer_single_parameter_from_literal

- Intent:
  - infer one generic parameter from literal argument
- Pattern:
```ts
function id<T>(x: T): T { return x }
let a = id(1)
```
- Expected:
  - compile pass
  - `T` inferred from literal context

#### IGI_PASS_004_infer_method_parameter_from_argument

- Intent:
  - infer method-level type parameter from method argument
- Pattern:
```ts
class Box {
  put<T>(x: T): T { return x }
}
new Box().put(1)
```
- Expected:
  - compile pass

#### IGI_PASS_005_method_default_fallback_to_enclosing_type

- Intent:
  - when no inference source exists, use enclosing class type argument as default
- Pattern:
```ts
class A<T> {
  bar<V = T>(): V {
    throw new Error()
  }
}
let a = new A<int>()
let x: int = a.bar()
```
- Expected:
  - compile pass
  - `V` resolved to `int`

#### IGI_PASS_006_method_inference_overrides_default

- Intent:
  - when inference source exists, inferred type wins over default `= T`
- Pattern:
```ts
class A<T> {
  foo<U = T>(p: U): U { return p }
}
let a = new A<int>()
let x: string = a.foo("x")
```
- Expected:
  - compile pass
  - `U = string`, not `int`

#### IGI_PASS_007_explicit_method_instantiation_override_default

- Intent:
  - explicit generic instantiation overrides implicit/default behavior
- Pattern:
```ts
class A<T> {
  bar<V = T>(): V {
    throw new Error()
  }
}
let a = new A<int>()
let x: string = a.bar<string>()
```
- Expected:
  - compile pass

#### IGI_PASS_008_infer_from_array_argument

- Intent:
  - infer type parameter from array-typed parameter position
- Pattern:
```ts
function first<T>(arr: T[]): T {
  return arr[0]
}
let x: int = first([1, 2, 3])
```
- Expected:
  - compile pass

### B. Compile-Fail

#### IGI_FAIL_001_function_no_inference_source

- Intent:
  - chapter-direct negative example
- Pattern:
```ts
function bar<T>(p: number) {}
bar(1)
```
- Expected:
  - compile-time error
  - type argument cannot be inferred

#### IGI_FAIL_002_method_no_inference_source_no_default

- Intent:
  - generic method has no inferable occurrence of own type parameter and no default
- Pattern:
```ts
class A {
  bar<T>(p: number): void {}
}
new A().bar(1)
```
- Expected:
  - compile-time error

#### IGI_FAIL_003_conflicting_inputs_same_type_variable

- Intent:
  - one type variable is forced by incompatible argument types
- Pattern:
```ts
class X {}
class Y {}
function foo<T>(x: T, y: T) {}
foo(new X(), new Y())
```
- Expected:
  - compile-time failure if no single valid inferred `T`
- Note:
  - verify exact compiler behavior against implementation

#### IGI_FAIL_004_assume_implicit_class_instantiation_from_constructor_only

- Intent:
  - distinguish class generic instantiation from function/method implicit instantiation
- Pattern:
```ts
class Box<T> {
  value: T
  constructor(v: T) { this.value = v }
}
let b = new Box(1)
```
- Expected:
  - ⚠️ skill 文档未明确说明，待使用者自行确认
- Note:
  - include as implementation-confirmation case, not normative pass/fail if spec text is absent

### C. Differential / Confirmation

#### IGI_DIFF_001_implicit_vs_explicit_same_method_result

- Intent:
  - compare implicit and explicit instantiation for same method call
- Pattern:
```ts
class A<T> {
  foo<U = T>(p: U): U { return p }
}
let a = new A<int>()
let x1: string = a.foo("x")
let x2: string = a.foo<string>("x")
```
- Expected:
  - both compile
  - same effective method result type

#### IGI_DIFF_002_default_fallback_only_when_no_information

- Intent:
  - verify default `= T` is used only when inference provides no information
- Pattern:
```ts
class A<T> {
  foo<U = T>(p: U): U { return p }
  bar<V = T>(): V { throw new Error() }
}
let a = new A<int>()
let x: string = a.foo("x")
let y: int = a.bar()
```
- Expected:
  - compile pass
  - `foo` uses inferred `string`
  - `bar` uses fallback `int`

## Recommended Execution Priority

### P0

- `IGI_PASS_001_basic_function_infer_same_args`
- `IGI_PASS_002_infer_arg_and_callback_return`
- `IGI_PASS_005_method_default_fallback_to_enclosing_type`
- `IGI_FAIL_001_function_no_inference_source`
- `IGI_FAIL_002_method_no_inference_source_no_default`

### P1

- `IGI_PASS_004_infer_method_parameter_from_argument`
- `IGI_PASS_006_method_inference_overrides_default`
- `IGI_PASS_007_explicit_method_instantiation_override_default`
- `IGI_DIFF_001_implicit_vs_explicit_same_method_result`
- `IGI_DIFF_002_default_fallback_only_when_no_information`

### P2

- `IGI_PASS_003_infer_single_parameter_from_literal`
- `IGI_PASS_008_infer_from_array_argument`
- `IGI_FAIL_003_conflicting_inputs_same_type_variable`
- `IGI_FAIL_004_assume_implicit_class_instantiation_from_constructor_only`

## Notes

- `IGI_FAIL_004` should be treated as a confirmation case unless supported by a more explicit chapter outside `5.2.3`.
- `IGI_FAIL_003` may depend on exact inference/subtyping details; compare against implementation behavior and related semantic chapters when generating executable tests.

# ArkTS Static Type-Safe Field Inheritance Test Design

## Objective

Verify the ArkTS static field inheritance model for class fields, field overriding, interface property implementation, accessor incompatibility, and polymorphic field access.

## Spec Basis

- `classes.md / Class Extension`
- `classes.md / Field Declarations`
- `classes.md / Static and Instance Fields`
- `classes.md / Override Fields`
- `classes.md / Implementing Required Interface Properties`
- `semantics.md / Subtyping`
- `semantics.md / Assignability`

## Coverage

| Area | Test Point | Expected |
|---|---|---|
| Basic inheritance | public/protected instance fields inherited by subclasses | compile pass |
| Field override | same-name same-type instance field override | compile pass |
| Explicit override | `override` must target a superclass field | invalid target fails |
| Type identity | override field type must be exactly the same | mismatch fails |
| Access identity | override field access modifier must be the same | mismatch fails |
| Readonly | readonly cannot be introduced when base field is writable | compile fail |
| Initialization | overridden field must be explicitly initialized | compile fail if missing |
| Accessor conflict | field cannot override accessor and accessor cannot override field | compile fail |
| Interface property | class field implements interface property | compile pass |
| Interface inheritance | superclass field implementation is inherited by derived class | compile pass |
| Interface form | field implementation cannot be changed to accessor in subclass | compile fail |
| Interface readonly | readonly interface property can be implemented by writable or readonly field | compile pass |
| Interface getter-only | getter-only interface property implemented by field generates getter only for interface reference | pass/fail by access form |
| Interface setter-only | setter-only interface property implemented by field generates setter only for interface reference | pass/fail by access form |
| Interface optional | optional interface property may use default implementation or field implementation | compile pass |
| Generic field | instantiated superclass field type must match derived field type | pass/fail by substitution |
| Optional field | optional field type is `T | undefined` and must match exactly | pass/fail |
| Late-init field | late-init field behaves as `T` for field access and same-type override | compile pass |
| Nullish field | `T`, `T | null`, and `T | undefined` are distinct override types | compile fail on mismatch |
| Union/literal | assignability is not enough; field override requires same type | mismatch fails |
| Array/tuple | array element and tuple length/type must match exactly | mismatch fails |
| Generic instance | different generic instantiations are not same field type | mismatch fails |
| Static field | static fields are not instance fields and cannot be override fields | compile fail |
| Static/instance name boundary | superclass static and subclass instance same name are separate; same for inverse | compile pass without override |
| Abstract field | exported abstract class field can be implemented by a concrete subclass and used through a subclass instance | compile pass |
| Abstract field missing implementation | non-abstract subclass should not omit inherited abstract field implementation | known issue if accepted |
| Runtime consistency | base, derived, and interface references must observe one field value | runtime pass |
| Cast consistency | cast between base/derived/interface references must not split field storage | runtime pass |

## Case Inventory

| Group | Count | Detail |
|---|---:|---|
| compile-pass | 28 | Positive compile-time and execution cases |
| compile-fail | 33 | Negative compile-time diagnostics with `@expect-error` comments |
| runtime | 6 | Polymorphic field access and initialization semantics |
| known-issues | 6 | Implementation issue reproductions excluded from stable validation |
| stable total | 67 | Full case-to-test-point mapping is maintained in `Type_Safe_Field_Inheritance_Traceability_Matrix.md` |

## Key Bug Guard

If the following pattern produces different values through `Base` and `Derived` references, the implementation is using field hiding instead of the ArkTS override field model:

```ts
class Base {
  f: Object = 5
}

class Derived extends Base {
  f: Object = "abc"
}

let d: Derived = new Derived()
let b: Base = d

arktest.assertEQ(d.f, "abc")
arktest.assertEQ(b.f, "abc")
```

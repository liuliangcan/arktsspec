# ArkTS Static Type-Safe Field Inheritance Developer Issue Report

## Background

This report is based on review of the following implementation diffs:

- `C:\Users\Administrator\Downloads\9971.diff`
- `C:\Users\Administrator\Downloads\9340.diff`
- `C:\Users\Administrator\Downloads\10918.diff`

Code repositories inspected:

- `/home/xhl/arkcompiler/ets_frontend`
- `/home/xhl/arkcompiler/runtime_core`

Normal regression status for `TypeSafeFieldInheritance`:

| Group | Count | Result |
|---|---:|---|
| compile-pass | 28 | PASS |
| compile-fail | 33 | PASS |
| runtime | 6 | PASS |
| Total | 67 | PASS |

Additional issue reproductions are stored in:

`Classes/ets_cases/TypeSafeFieldInheritance/known-issues`

## WSL Reproduction Summary

Executed with:

```bash
cd /home/xhl/arkcompiler/test
./run.sh <known-issue-case>
```

| Case | Actual Result |
|---|---|
| `FIELD_INHERIT_KNOWN_ISSUE_001_generic_concrete_implicit_override_split_storage.ets` | Compile success, runtime assertion failed: base reference reads `base` instead of `derived` |
| `FIELD_INHERIT_KNOWN_ISSUE_002_generic_concrete_explicit_override_crash.ets` | es2panda crash in `ETSGen::FormClassPropReference` |
| `FIELD_INHERIT_KNOWN_ISSUE_003_override_field_lambda_pseudo_initialization.ets` | Compile success, runtime assertion failed: value remains `1` |
| `FIELD_INHERIT_KNOWN_ISSUE_004_override_field_dead_branch_pseudo_initialization.ets` | Compile success, runtime assertion failed: value remains `1` |
| `FIELD_INHERIT_KNOWN_ISSUE_005_override_field_after_return_pseudo_initialization.ets` | Compile success with unreachable warning, runtime assertion failed: value remains `1` |
| `FIELD_INHERIT_KNOWN_ISSUE_006_abstract_field_missing_implementation.ets` | Compile success, runtime reads implicit default value `0` although non-abstract subclass omits inherited abstract field implementation |

## Issue 1: Generic Base Field Concrete Instantiation Is Not Bound As Override

### Reproduction Case

`known-issues/FIELD_INHERIT_KNOWN_ISSUE_001_generic_concrete_implicit_override_split_storage.ets`

```ts
class KnownIssue001Base<T> {
  field: T

  constructor(value: T) {
    this.field = value
  }
}

class KnownIssue001Derived extends KnownIssue001Base<string> {
  field: string = 'derived'

  constructor() {
    super('base')
  }
}

let d: KnownIssue001Derived = new KnownIssue001Derived()
let b: KnownIssue001Base<string> = d

arktest.assertEQ(d.field, 'derived')
arktest.assertEQ(b.field, 'derived')
```

### Expected

`KnownIssue001Derived.field` overrides `KnownIssue001Base<string>.field`. Access through derived reference and base reference should observe the same field value:

```text
d.field == 'derived'
b.field == 'derived'
```

### Actual

WSL validation:

```text
expected equality failed: 'base' === 'derived'
```

Derived reference reads `derived`, but base reference reads `base`, indicating split field storage.

### Suspected Implementation Cause

`/home/xhl/arkcompiler/ets_frontend/ets2panda/checker/ETSAnalyzer.cpp`

In `CheckOverridenFieldImpl`, the function returns before setting override metadata:

```cpp
if (!st->TsType()->IsETSTypeParameter() && propVar->Declaration()->Node()->IsClassProperty()) {
    auto *baseProp = propVar->Declaration()->Node()->AsClassProperty();
    if (baseProp->TsType() != nullptr && baseProp->TsType()->IsETSTypeParameter()) {
        return;
    }
}

st->SetOverride();
st->SetBasePropertyVar(propVar);
```

Because `SetOverride()` and `SetBasePropertyVar()` are skipped, codegen treats the derived field as a separate field instead of using the base field symbol.

## Issue 2: Explicit Override In The Same Generic Scenario Crashes es2panda

### Reproduction Case

`known-issues/FIELD_INHERIT_KNOWN_ISSUE_002_generic_concrete_explicit_override_crash.ets`

```ts
class KnownIssue002Base<T> {
  field: T

  constructor(value: T) {
    this.field = value
  }
}

class KnownIssue002Derived extends KnownIssue002Base<string> {
  override field: string = 'derived'

  constructor() {
    super('base')
  }
}
```

### Expected

Compile and run successfully. `override field: string` should bind to `KnownIssue002Base<string>.field`.

### Actual

es2panda crashes during compilation:

```text
es2panda unexpectedly terminated
#1 ark::es2panda::compiler::ETSGen::FormClassPropReference(...)
#2 ark::es2panda::compiler::ETSCompiler::Compile(ark::es2panda::ir::ClassProperty const*) const
#3 ark::es2panda::compiler::ETSFunction::CompileConstructorWithExplicitSuper(...)
```

### Suspected Implementation Cause

Same root cause as Issue 1. The node still has `override`, but `BasePropertyVar()` is not set. Codegen expects override field metadata to be complete:

`/home/xhl/arkcompiler/ets_frontend/ets2panda/compiler/core/ETSGen.cpp`

```cpp
LoadProperty(node, var->TsType(), GetThisReg(), FormClassPropReference(var));
```

The crash stack points to `FormClassPropReference` when compiling the overridden field initializer.

## Issue 3: Overridden Field Initialization Check Accepts Non-Executed Assignments

### Reproduction Cases

- `known-issues/FIELD_INHERIT_KNOWN_ISSUE_003_override_field_lambda_pseudo_initialization.ets`
- `known-issues/FIELD_INHERIT_KNOWN_ISSUE_004_override_field_dead_branch_pseudo_initialization.ets`
- `known-issues/FIELD_INHERIT_KNOWN_ISSUE_005_override_field_after_return_pseudo_initialization.ets`

### Lambda Case

```ts
class KnownIssue003Base {
  field: int = 1
}

class KnownIssue003Derived extends KnownIssue003Base {
  override field: int

  constructor() {
    super()
    let init = () => {
      this.field = 2
    }
  }
}

let v: KnownIssue003Derived = new KnownIssue003Derived()
arktest.assertEQ(v.field, 2)
```

### Expected

Compilation should fail because the overridden field is not initialized by actually executed constructor code.

### Actual

Compilation succeeds, but runtime still reads the base initializer value:

```text
expected equality failed: '1' === '2'
```

The same behavior occurs for:

```ts
if (false) {
  this.field = 2
}
```

and:

```ts
return
this.field = 2
```

### Suspected Implementation Cause

`/home/xhl/arkcompiler/ets_frontend/ets2panda/checker/ETSAnalyzer.cpp`

`CheckFieldInitializationInBody` uses recursive AST scanning:

```cpp
body->IterateRecursively([&](ir::AstNode *node) {
    ...
    if (member->Object() && member->Object()->IsThisExpression() &&
        member->Property()->IsIdentifier() &&
        member->Property()->AsIdentifier()->Name() == st->Id()->Name()) {
        isInitialized = true;
    }
});
```

This does not distinguish actual constructor execution flow from nested lambdas, dead branches, or unreachable code.

## Suggested Fix Direction

1. For generic base fields, compare the effective instantiated base field type against the derived field type, but still set override metadata when the types are valid:

```cpp
st->SetOverride();
st->SetBasePropertyVar(propVar);
```

must not be skipped for a valid override.

2. If type comparison must special-case base type parameters, do not `return` before metadata setup. Use substituted field type from the instantiated superclass.

3. Replace recursive assignment scan with constructor definite-assignment control-flow analysis, or at minimum exclude:

- nested function/lambda bodies;
- unreachable code;
- statically false branches;
- assignments after `return` or `throw`.

4. Add regression tests for:

- `class D extends B<string> { field: string = ... }`;
- `class D extends B<string> { override field: string = ... }`;
- overridden field assignment inside lambda;
- overridden field assignment inside `if (false)`;
- overridden field assignment after `return`.

## Issue 4: Non-Abstract Subclass Can Omit Abstract Field Implementation

### Reproduction Case

`known-issues/FIELD_INHERIT_KNOWN_ISSUE_006_abstract_field_missing_implementation.ets`

```ts
export abstract class FieldInheritKnownIssue006Base {
  abstract field: int
}

class FieldInheritKnownIssue006Child extends FieldInheritKnownIssue006Base {
}

function main(): void {
  let child: FieldInheritKnownIssue006Child = new FieldInheritKnownIssue006Child()
  arktest.assertEQ(child.field, 0)
}
```

### Expected

The non-abstract subclass should explicitly implement the inherited abstract field, or the compiler should reject the class.

### Actual

WSL validation:

```text
compile success
runtime success, child.field reads implicit default value 0
```

### Spec Basis / Concern

`classes.md / Abstract Classes` describes abstract classes as blueprints that define common fields and methods that subclasses must implement. Current implementation accepts the missing field implementation and materializes an implicit default field value instead.

### Suggested Fix Direction

Add an abstract-field implementation check for non-abstract subclasses, similar to inherited abstract method checks, or clarify the spec if `abstract field` is intended to behave differently from abstract methods.

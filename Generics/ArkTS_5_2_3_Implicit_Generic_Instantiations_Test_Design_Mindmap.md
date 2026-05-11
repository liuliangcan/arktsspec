# ArkTS 5.2.3 Implicit Generic Instantiations Test Design Mindmap

## Scope

- Spec chapter: `5.2.3 Implicit Generic Instantiations`
- Primary basis:
  - `C:\Users\Administrator\.codex\skills\arkts-static-spec\spec\generics.md`
- Directly referenced dependent rules:
  - `Type Inference`
  - `Type Parameter Default`
  - `Assignability`
- Focus:
  - Generic function / method implicit instantiation
  - Type argument inference success / failure
  - Default type propagation from generic class/interface type parameter
  - Boundary conditions explicitly described in the chapter

## Mindmap

```mermaid
mindmap
  root((ArkTS 5.2.3 Implicit Generic Instantiations))
    Rule Entry
      Definition
        type arguments not written explicitly
        type arguments inferred from context
      Failure Rule
        cannot infer type arguments
        compile-time error
      Applicability
        generic functions
        generic methods
        not for generic classes alone
        not for generic interfaces alone
    Positive Cases
      Generic Function Inference
        same concrete argument types
          foo<G>(x:G,y:G)
          foo(new Object,new Object)
          infer G as Object
        mixed parameter and callback result
          process<P,R>(arg:P,cb:(p:P)=>R)
          infer P from arg
          infer R from callback return
        single generic parameter from one argument
          id<T>(x:T)
          infer T from literal
          infer T from variable
          infer T from object expression when valid
        multiple parameters same type variable
          infer from all positions
          consistent same-type inputs
        optional callback present
          infer when callback supplied
      Generic Method Inference
        method on nongeneric class
          infer own method type parameters
        method on generic class
          own type parameter inferred from method arguments
        method on generic interface implementation
          infer through instance method call
      Default Type Propagation
        class A<T>
        foo<U = T>(p:U)
          explicit argument present
            infer U from argument
          argument absent impossible unless signature allows
        bar<V = T>()
          no inference source
          use enclosing class type argument T
        distinct type sanity
          a is A<X1>
          a.foo(new X2) infer X2
          a.bar() use X1
    Negative Cases
      No Inference Source
        bar<T>(p:number)
        bar(1)
        compile-time error
      Method No Inference Source
        class A<T>{ bar<U>(p:number){} }
        a.bar(1)
        compile-time error if no default and no inference source
      Contradictory Inference Inputs
        one type variable from incompatible arguments
        x:G y:G with distinct non-unifiable types
        expect compile-time error or no valid inference
      Callback Does Not Provide R
        cb body lacks inferable return
        verify chapter example style with void
        contrast inferable vs uninferable forms
      Invalid Applicability
        implicit instantiation attempt on class name alone
        generic class requires explicit or contextual type instantiation outside this rule
        generic interface type reference without explicit args
    Explicit vs Implicit Contrast
      Same Call Path
        a.foo(new X2)
        a.foo<X2>(new X2)
        both valid, source differs
      Defaulted Method Type Parameter
        a.bar()
        a.bar<X2>()
        implicit uses enclosing T
        explicit overrides default
      Test Goal
        ensure explicit instantiation bypasses inference need
    Inference Sources
      Positional Arguments
        direct value arguments
        object/class instance arguments
      Callback Signature
        parameter links P
        callback return links R
      Enclosing Generic Receiver
        method default type equals class type parameter
      Absent Sources
        no relevant generic occurrence in parameter types
        should fail
    Coverage Axes
      Entity Kind
        generic function
        generic method
        method in generic class
        method in generic interface impl
      Type Variable Count
        single type parameter
        multiple type parameters
        mixed inferred and defaulted
      Inference Outcome
        full inference success
        partial inference plus default
        complete inference failure
      Argument Shape
        primitive literals
        class instances
        arrays
        callbacks
        no-arg method call
    Suggested Test Buckets
      compile-pass
        infer from same-typed args
        infer P and R together
        infer method generic arg
        default from enclosing T
        explicit override still valid
      compile-fail
        cannot infer type argument
        method generic no source no default
        conflicting inputs for same type variable
        misuse outside functions or methods
      differential
        implicit vs explicit same result
        defaulted method uses class type param only when no source
    Case Matrix
      P1 Core
        IGI_PASS_001 basic generic function inference
        IGI_PASS_002 infer P and R from arg and callback
        IGI_FAIL_001 no inference source in function
        IGI_PASS_003 method default falls back to enclosing T
      P2 Methods
        IGI_PASS_004 method inference overrides default
        IGI_FAIL_002 method no source and no default
        IGI_PASS_005 explicit instantiation on method
      P3 Edge
        IGI_FAIL_003 contradictory same-type-variable inputs
        IGI_DIFF_001 implicit vs explicit equivalence
        IGI_DIFF_002 no-arg default vs explicit override
```

## Detailed Test Design

### 1. Core normative points to verify

1. Implicit instantiation means type arguments are omitted at call site.
2. Omitted type arguments must be inferred from context.
3. If inference fails, a compile-time error must occur.
4. Implicit instantiation applies only to generic functions and methods.
5. For a method of a generic class/interface, if the method has its own type parameter default equal to an enclosing type parameter and no inference information is available, the enclosing type argument must be used.

### 2. Positive test groups

#### 2.1 Generic function inference from direct arguments

- Infer single type parameter from identical concrete argument types.
- Infer one type parameter from a primitive literal.
- Infer one type parameter from a class instance.
- Infer one type parameter from an array argument when the parameter type directly contains the type variable.

#### 2.2 Generic function inference from callback-related context

- Infer `P` from ordinary argument and `R` from callback return.
- Use chapter example pattern:
  - `process<P, R>(arg: P, cb?: (p: P) => R): P | R`
  - `process(123, () => {})`
  - Verify `P = int`, `R = void`

#### 2.3 Generic method inference

- Infer method type parameter from method argument type.
- Infer method type parameter on an instance of a generic class.
- Infer method type parameter on a concrete implementation of a generic interface.

#### 2.4 Default type propagation from enclosing generic type

- `class A<T> { bar<V = T>() {} }`
- `let a = new A<X1>()`
- `a.bar()` should use `X1` as `V`
- Contrast with `a.bar<X2>()`

### 3. Negative test groups

#### 3.1 No inference source

- Direct chapter example:
  - `function bar<T>(p: number) {}`
  - `bar(1)` must be a compile-time error

#### 3.2 Method no-source failure

- Generic method where method type parameter does not appear in inferable parameter positions and has no default.
- Calling such method without explicit type arguments must fail.

#### 3.3 Conflicting inference

- One type variable constrained by multiple argument positions with incompatible concrete types.
- Target:
  - detect failure to infer a single consistent type argument

#### 3.4 Invalid use outside supported entity kinds

- Ensure test design distinguishes:
  - implicit instantiation of generic function/method: supported
  - generic class/interface references: this chapter does not define them as implicit generic instantiations

### 4. Differential tests

These are useful because the chapter explicitly contrasts implicit and explicit method instantiation.

- `a.foo(new X2)` vs `a.foo<X2>(new X2)`
- `a.bar()` vs `a.bar<X2>()`
- Confirm:
  - implicit form uses inference or default fallback
  - explicit form uses provided type argument directly

### 5. Recommended case inventory

#### Compile-pass

- `IGI_PASS_001_basic_function_infer_same_args`
- `IGI_PASS_002_function_infer_arg_and_callback_return`
- `IGI_PASS_003_method_infer_from_argument`
- `IGI_PASS_004_method_default_uses_enclosing_type_argument`
- `IGI_PASS_005_explicit_method_instantiation_override_default`
- `IGI_PASS_006_function_infer_from_array_argument`

#### Compile-fail

- `IGI_FAIL_001_function_no_inference_source`
- `IGI_FAIL_002_method_no_inference_source_no_default`
- `IGI_FAIL_003_conflicting_inputs_same_type_variable`
- `IGI_FAIL_004_call_pattern_assuming_implicit_class_instantiation`

#### Differential / semantic confirmation

- `IGI_DIFF_001_implicit_vs_explicit_same_effect`
- `IGI_DIFF_002_default_fallback_only_when_no_inference_info`

## Minimal reference examples

```ts
function foo<G>(x: G, y: G) {}
foo(new Object, new Object)
```

```ts
function process<P, R>(arg: P, cb?: (p: P) => R): P | R {
  return cb != undefined ? cb(arg) : arg
}
process(123, () => {})
```

```ts
function bar<T>(p: number) {}
bar(1) // compile-time error
```

```ts
class A<T> {
  foo<U = T>(p: U) {}
  bar<V = T>() {}
}
```

## Output use

- Suitable as the top-level design file before generating `.ets` test cases.
- Can be further split into:
  - compile-pass case catalog
  - compile-fail case catalog
  - XTS / Hypium / arktest concrete test files


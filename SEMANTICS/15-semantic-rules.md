# Chapter 15 Semantic Rules (第15章 语义规则)

This Chapter contains semantic rules to be used throughout this Specification document. The description of the rules is more or less informal. Some details are omitted to simplify the understanding.

本章包含在本规范文档中通用的语义规则。规则的描述或多或少是非形式化的。为了简化理解，省略了一些细节。

---

## 15.1 Semantic Essentials (语义基础)

The section gives a brief introduction to the major semantic terms and their usage in several contexts.

本节简要介绍主要的语义术语及其在多种上下文中的用法。

### 15.1.1 Type of Standalone Expression (独立表达式的类型)

Standalone expression (see Type of Expression) is an expression for which there is no target type in the context where the expression is used. The type of a standalone expression is determined as follows:

独立表达式（参见表达式的类型）是指在使用的上下文中没有目标类型的表达式。独立表达式的类型按如下方式确定：

- In case of Constant Expressions, including Numeric Literals, the type is inferred using Type Inference for Constant Expressions.
- In case of an Array Literal, the type is inferred from the elements (see Array Type Inference from Types of Elements).
- In case of an Object Literal, the type cannot be inferred and a compile-time error occurs.
- Otherwise, the type is defined as in Type of Expression.

- 对于常量表达式，包括数值字面量，使用常量表达式的类型推断来推断类型。
- 对于数组字面量，类型从元素推断（参见从元素类型进行数组类型推断）。
- 对于对象字面量，类型无法推断，将发生编译时错误。
- 否则，类型按表达式的类型中的定义确定。

The situation is represented in the example below:

如下示例展示了上述情况：

```typescript
function foo() {
  1          // type is int
  1.0        // type is number
  [1.0, 2.0] // type is number[]
  [1, "aa"]  // type is (int | string)
}
```

### 15.1.2 Specifics of Assignment-like Contexts (类赋值上下文的特性)

Assignment-like context (see Assignment-like Contexts) can be considered as an assignment `x = expr`, where `x` is a left-hand-side expression, and `expr` is a right-hand-side expression. E.g., there is an implicit assignment of `expr` to the formal parameter `foo` in the call `foo(expr)`, and implicit assignments to elements or properties in Array Literal and Object Literal.

类赋值上下文（参见类赋值上下文）可以被视为赋值 `x = expr`，其中 `x` 是左侧表达式，`expr` 是右侧表达式。例如，在调用 `foo(expr)` 中存在将 `expr` 隐式赋值给形参 `foo`，以及在数组字面量和对象字面量中存在对元素或属性的隐式赋值。

Assignment-like context is specific in that the type of a left-hand-side expression is known, but the type of a right-hand-side expression is not necessarily known in the context as follows:

类赋值上下文的特殊之处在于左侧表达式的类型是已知的，但右侧表达式的类型在上下文中不一定已知，具体如下：

- If the type of a right-hand-side expression is known from the expression itself, then the Assignability check is performed as in the example below:

- 如果右侧表达式的类型可以从表达式本身获知，则执行可赋值性检查，如下例所示：

```typescript
function foo(x: string, y: string) {
  x = y // OK, assignability is checked
}
```

- Otherwise, an attempt is made to apply the type of the left-hand-side expression to the right-hand-side expression. A compile-time error occurs if the attempt fails as in the example below:

- 否则，尝试将左侧表达式的类型应用于右侧表达式。如果尝试失败，则发生编译时错误，如下例所示：

```typescript
function foo(x: int, y: double[]) {
  x = 1       // OK, type of 1 is inferred from type of x
  y = [1, 2]  // OK, array literal is evaluated as [1.0, 2.0]
}
```

### 15.1.3 Specifics of Variable Initialization Context (变量初始化上下文的特性)

If the variable or a constant declaration (see Variable and Constant Declarations) has an explicit type annotation, then the same rules as for assignment-like contexts apply. Otherwise, there are two cases for `let x = expr` (see Type Inference from Initializer) as follows:

如果变量或常量声明（参见变量和常量声明）具有显式类型注解，则适用与类赋值上下文相同的规则。否则，`let x = expr` 有以下两种情况（参见从初始化器推断类型）：

- The type of the right-hand-side expression is known from the expression itself, then this type becomes the type of the variable as in the example below:

- 右侧表达式的类型可以从表达式本身获知，则该类型成为变量的类型，如下例所示：

```typescript
function foo(x: int) {
  let y = x // type of y is int
}
```

- Otherwise, the type of `expr` is evaluated as type of a standalone expression (see Type of Standalone Expression) as in the example below:

- 否则，`expr` 的类型按独立表达式的类型（参见独立表达式的类型）进行求值，如下例所示：

```typescript
function foo() {
  let x = 1       // x is of type int (default type of 1)
  let y = [1, 2]  // y is of type number[]
}
```

### 15.1.4 Specifics of Numeric Operator Contexts (数值运算符上下文的特性)

The postfix and prefix increment and decrement operators evaluate `byte` and `short` operands without widening. It is also true for an assignment operator (considering assignment as a binary operator). For other numeric operators, the operands of unary and binary numeric expressions are widened to a larger numeric type. The minimum type is `int`. None of those operators evaluates values of types `byte` and `short` without widening. Details of specific operators are discussed in corresponding sections of the Specification.

后缀和前缀自增、自减运算符对 `byte` 和 `short` 操作数求值时不进行宽化。赋值运算符也是如此（将赋值视为二元运算符）。对于其他数值运算符，一元和二元数值表达式的操作数会被宽化为更大的数值类型。最小类型是 `int`。这些运算符都不会在不宽化的情况下对 `byte` 和 `short` 类型的值求值。特定运算符的详细内容在规范的相关章节中讨论。

### 15.1.5 Specifics of String Operator Contexts (字符串运算符上下文的特性)

If one operand of the binary operator `'+'` is of type `string`, then the string conversion applies to another non-string operand to convert it to string (see String Concatenation and String Operator Contexts).

如果二元运算符 `'+'` 的一个操作数是 `string` 类型，则对另一个非字符串操作数应用字符串转换，将其转换为字符串（参见字符串拼接和字符串运算符上下文）。

### 15.1.6 Other Contexts (其他上下文)

The only semantic rule for all other contexts, and specifically for Overriding, is to use Subtyping.

所有其他上下文（特别是重写）的唯一语义规则是使用子类型关系。

### 15.1.7 Specifics of Type Parameters (类型参数的特性)

If the type of a left-hand-side expression in assignment-like context (see Assignment-like Contexts) is a type parameter, then it provides no additional information for type inference even where a type parameter constraint is set. If the target type of an expression is a type parameter, then the type of the expression is inferred as the type of a standalone expression (see Type of Standalone Expression). The semantics is represented in the example below:

如果类赋值上下文（参见类赋值上下文）中左侧表达式的类型是类型参数，则即使设置了类型参数约束，也不为类型推断提供额外信息。如果表达式的目标类型是类型参数，则表达式的类型按独立表达式的类型（参见独立表达式的类型）进行推断。语义如下例所示：

```typescript
function foo<T extends number>(x: T) {}
foo(1) // Compile-time error
```

The type of `1` in the example above is inferred as `int` (default type of an integer literal). The expression is considered as `foo<int>(1)` and causes a compile-time error because `int` is not a subtype of `number` (type parameter constraint). Explicit type argument `foo<number>(1)` must be used to have such code compiled with no errors.

上例中 `1` 的类型被推断为 `int`（整数型字面量的默认类型）。该表达式被视为 `foo<int>(1)`，由于 `int` 不是 `number` 的子类型（类型参数约束），因此导致编译时错误。必须使用显式类型参数 `foo<number>(1)` 才能使代码无编译错误。

### 15.1.8 Semantic Essentials Summary (语义基础摘要)

Major semantic terms are listed below:

主要语义术语如下：

- Type of Expression (表达式的类型)；
- Assignment-like Contexts (类赋值上下文)；
- Type Inference from Initializer (从初始化器推断类型)；
- Numeric Operator Contexts (数值运算符上下文)；
- String Operator Contexts (字符串运算符上下文)；
- Subtyping (子类型关系)；
- Assignability (可赋值性)；
- Overriding (重写)；
- Overloading (重载)；
- Type Inference (类型推断)。


---

## 15.2 Subtyping (\u5b50\u7c7b\u578b\u5173\u7cfb)

Subtype relationship between types S and T, where S is a subtype of T (recorded as S<:T), means that any object of type S can be safely used in any context to replace an object of type T. The opposite relation (recorded as T:>S) is called supertype relationship. Each type is its own subtype and supertype (S<:S and S:>S). By the definition of S<:T, type T belongs to the set of supertypes of type S. The set of supertypes includes all direct supertypes (discussed in subsections), and all their respective supertypes. More formally speaking, the set is obtained by reflexive and transitive closure over the direct supertype relation.

\u7c7b\u578b S \u548c T \u4e4b\u95f4\u7684\u5b50\u7c7b\u578b\u5173\u7cfb\uff0c\u5176\u4e2d S \u662f T \u7684\u5b50\u7c7b\u578b\uff08\u8bb0\u4e3a S<:T\uff09\uff0c\u610f\u5473\u7740\u7c7b\u578b S \u7684\u4efb\u4f55\u5bf9\u8c61\u90fd\u53ef\u4ee5\u5b89\u5168\u5730\u5728\u4efb\u4f55\u4e0a\u4e0b\u6587\u4e2d\u66ff\u4ee3\u7c7b\u578b T \u7684\u5bf9\u8c61\u3002\u76f8\u53cd\u7684\u5173\u7cfb\uff08\u8bb0\u4e3a T:>S\uff09\u79f0\u4e3a\u8d85\u7c7b\u578b\u5173\u7cfb\u3002\u6bcf\u4e2a\u7c7b\u578b\u90fd\u662f\u5176\u81ea\u8eab\u7684\u5b50\u7c7b\u578b\u548c\u8d85\u7c7b\u578b\uff08S<:S \u548c S:>S\uff09\u3002\u6839\u636e S<:T \u7684\u5b9a\u4e49\uff0c\u7c7b\u578b T \u5c5e\u4e8e\u7c7b\u578b S \u7684\u8d85\u7c7b\u578b\u96c6\u5408\u3002\u8be5\u8d85\u7c7b\u578b\u96c6\u5408\u5305\u62ec\u6240\u6709\u76f4\u63a5\u8d85\u7c7b\u578b\uff08\u5728\u5404\u5c0f\u8282\u4e2d\u8ba8\u8bba\uff09\u4ee5\u53ca\u5b83\u4eec\u5404\u81ea\u7684\u6240\u6709\u8d85\u7c7b\u578b\u3002\u66f4\u5f62\u5f0f\u5316\u5730\u8bf4\uff0c\u8be5\u96c6\u5408\u662f\u901a\u8fc7\u5bf9\u76f4\u63a5\u8d85\u7c7b\u578b\u5173\u7cfb\u8fdb\u884c\u81ea\u53cd\u548c\u4f20\u9012\u95ed\u5305\u83b7\u5f97\u7684\u3002


---

## 15.2 Subtyping (子类型关系)

Subtype relationship between types `S` and `T`, where `S` is a subtype of `T` (recorded as `S<:T`), means that any object of type `S` can be safely used in any context to replace an object of type `T`. The opposite relation (recorded as `T:>S`) is called supertype relationship. Each type is its own subtype and supertype (`S<:S` and `S:>S`). By the definition of `S<:T`, type `T` belongs to the set of supertypes of type `S`. The set of supertypes includes all direct supertypes (discussed in subsections), and all their respective supertypes. More formally speaking, the set is obtained by reflexive and transitive closure over the direct supertype relation.

类型 `S` 和 `T` 之间的子类型关系，其中 `S` 是 `T` 的子类型（记为 `S<:T`），意味着类型 `S` 的任何对象都可以安全地在任何上下文中替代类型 `T` 的对象。相反的关系（记为 `T:>S`）称为超类型关系。每个类型都是其自身的子类型和超类型（`S<:S` 和 `S:>S`）。根据 `S<:T` 的定义，类型 `T` 属于类型 `S` 的超类型集合。该超类型集合包括所有直接超类型（在各小节中讨论）以及它们各自的所有超类型。更形式化地说，该集合是通过对直接超类型关系进行自反和传递闭包获得的。

The terms subclass, subinterface, superclass, and superinterface are used in the following sections as synonyms for subtype and supertype when considering non-generic classes, generic classes, or interface types.

在考虑非泛型类、泛型类或接口类型时，以下各节中的子类、子接口、超类和超接口等术语是子类型和超类型的同义词。

If a relationship of two types is not described in one of the following sections, then the types are not related to each other. Specifically, two Resizable Array Types and two Tuple Types are not related to each other, except where they are identical (see Type Identity).

如果两个类型的关系未在以下任一小节中描述，则这两个类型互不相关。具体而言，两个可变长数组类型和两个元组类型互不相关，除非它们完全相同（参见类型同一性）。

```typescript
class Base {}
class Derived extends Base {}

function not_a_subtype(
  ab: Array<Base>, ad: Array<Derived>,
  tb: [Base, Base], td: [Derived, Derived],
) {
  ab = ad // Compile-time error
  tb = td // Compile-time error
}
```

### 15.2.1 Subtyping for Non-Generic Classes and Interfaces (非泛型类和接口的子类型关系)

`S` for non-generic classes and interfaces is a direct subclass or subinterface of `T` (or of `Object` type) when one of the following conditions is true:

对于非泛型类和接口，`S` 是 `T`（或 `Object` 类型）的直接子类或子接口，当以下条件之一为真时：

- Class `S` is a direct subtype of class `T` (`S<:T`) if `T` is mentioned in the `extends` clause of `S` (see Class Extension Clause).

- 如果 `T` 出现在 `S` 的 `extends` 子句中（参见类扩展子句），则类 `S` 是类 `T` 的直接子类型（`S<:T`）。

```typescript
// Illustrating S<:T
class T {}
class S extends T {}
function foo(t: T) {}

// Using T
foo(new T)

// Using S (S<:T)
foo(new S)
```

- Class `S` is a direct subtype of class `Object` (`S<:Object`) if `S` has no Class Extension Clause.

- 如果类 `S` 没有类扩展子句，则类 `S` 是 `Object` 的直接子类型（`S<:Object`）。

```typescript
// Illustrating S<:Object
class S {}
function foo(o: Object) {}

// Using Object
foo(new Object)

// Using S (S<:Object)
foo(new S)
```

- Class `S` is a direct subtype of interface `T` (`S<:T`) if `T` is mentioned in the `implements` clause of `S` (see Class Implementation Clause).

- 如果 `T` 出现在 `S` 的 `implements` 子句中（参见类实现子句），则类 `S` 是接口 `T` 的直接子类型（`S<:T`）。

```typescript
// Illustrating S<:T
// S is class, T is interface
interface T {}
class S implements T {}
function foo(t: T) {}
let s: S = new S

// Using T
let t: T = s
foo(t)

// Using S (S<:T)
foo(s)
```

- Interface `S` is a direct subtype of interface `T` (`S<:T`) if `T` is mentioned in the `extends` clause of `S` (see Superinterfaces and Subinterfaces).

- 如果 `T` 出现在 `S` 的 `extends` 子句中（参见超接口和子接口），则接口 `S` 是接口 `T` 的直接子类型（`S<:T`）。

```typescript
// Illustrating S<:T
// S is interface, T is interface
interface T {}
interface S extends T {}
function foo(t: T) {}
let t: T
let s: S

// Using T
class A implements T {}
t = new A
foo(t)

// Using S (S<:T)
class B implements S {}
s = new B
foo(s)
```

- Interface `S` is a direct subtype of class `Object` (`S<:Object`) if `S` has no `extends` clause (see Superinterfaces and Subinterfaces).

- 如果接口 `S` 没有 `extends` 子句（参见超接口和子接口），则接口 `S` 是 `Object` 的直接子类型（`S<:Object`）。

```typescript
// Illustrating subinterface of Object
interface S {}
function foo(o: Object) {}

// Using Object
foo(new Object)

// Using subinterface of Object
class A implements S {}
let s: S = new A
foo(s)
```

### 15.2.2 Subtyping for Generic Classes and Interfaces (泛型类和接口的子类型关系)

A generic class or generic interface is declared as `C<F1,...,Fn>`, where `n > 0` is a direct subtype of another generic class or interface `T`, if one of the following conditions is true:

泛型类或泛型接口声明为 `C<F1,...,Fn>`，其中 `n > 0`，是另一个泛型类或接口 `T` 的直接子类型，如果满足以下条件之一：

- `T` is a direct superclass of `C<F1,...,Fn>` mentioned in the `extends` clause of `C`.

- `T` 是 `C` 的 `extends` 子句中提到的 `C<F1,...,Fn>` 的直接超类。

```typescript
// T<U, V> is direct superclass of C<U,V>
// T<U, V> >: C<U, V>

class T<U, V> {
  foo(p: U | V): U | V { return p }
}

class C<U, V> extends T<U, V> {
  bar(u: U): U { return u }
}

// OK, exact match
let t: T<int, boolean> = new T<int, boolean>
let c: C<int, boolean> = new C<int, boolean>

// OK, assigning to direct superclass
t = new C<int, boolean>

// Compile-time error, cannot assign to subclass
c = new T<int, boolean>
```

- `T` is one of direct superinterfaces of `C<F1,...,Fn>` (see Superinterfaces and Subinterfaces).

- `T` 是 `C<F1,...,Fn>` 的直接超接口之一（参见超接口和子接口）。

```typescript
// Interface I<U, V> is direct superinterface of J<U,V>, X<U, V>

interface I<U, V> {
  foo(u: U): U;
  bar(v: V): V;
}

interface J<U, V> extends I<U, V> {
  foo(u: U): U
  bar(v: V): V
  foo1(p: U | V): U | V
}

class X<U, V> implements I<U, V> {
  foo(u: U): U { return u }
  bar(v: V): V { return v }
}

// Y<U,V> <: J<U, V> (directly)
// Also Y<U, V> <: I<U, V> (transitively)
class Y<U, V> implements J<U, V> {
  foo(u: U): U { return u }
  bar(v: V): V { return v }
  foo1(p: U | V): U | V { return p }
}

let i: I<int, boolean>
let j: J<int, boolean>
let x = new X<int, boolean>
let y = new Y<int, boolean>

// OK, assigning to direct supertypes
i = x
j = y

// OK, assigning subinterface (J<:I)
i = j

// Compile-time error, cannot assign superinterface (I>:J)
j = i
```

- `T` is type `Object` (`C<:Object`) if `C<F1,...,Fn>` is either a generic class type with no direct superclasses, or a generic interface type with no direct superinterfaces.

- 如果 `C<F1,...,Fn>` 是没有直接超类的泛型类类型，或没有直接超接口的泛型接口类型，则 `T` 是 `Object` 类型（`C<:Object`）。

The direct supertype of a type parameter is the type specified as the constraint of that type parameter. If type parameters of a generic class or an interface have a variance specified (see Type Parameter Variance), then the subtyping for instantiations of the class or the interface is determined in accordance with the variance of the appropriate type parameter. For example, if a generic class `G<in T1, out T2>` is defined, `S>:U` and `T<:V`, then `G<S,T> <: G<U,V>`.

类型参数的直接超类型是指定为该类型参数约束的类型。如果泛型类或接口的类型参数指定了型变（参见类型参数型变），则类或接口实例化的子类型关系根据相应类型参数的型变确定。例如，如果定义了泛型类 `G<in T1, out T2>`，且 `S>:U` 和 `T<:V`，则 `G<S,T> <: G<U,V>`。

```typescript
// Subtyping illustration for a generic with parameter variance

// U1 <: U0
class U0 {}
class U1 extends U0 {}

// Generic with contravariant parameter
class E<in T> {}

let e0: E<U0> = new E<U1> // Compile-time error, E<U0> is subtype of E<U1>
let e1: E<U1> = new E<U0> // OK, E<U1> is supertype for E<U0>

// Generic with covariant parameter
class F<out T> {}

let f0: F<U0> = new F<U1> // OK, F<U0> is supertype for F<U1>
let f1: F<U1> = new F<U0> // Compile-time error, F<U1> is subtype of F<U0>
```

### 15.2.3 Subtyping for Literal Types (字面量类型的子类型关系)

Any string literal type (see String Literal Types) is subtype of type `string`. It affects overriding as shown in the example below:

任何字符串字面量类型（参见字符串字面量类型）都是 `string` 类型的子类型。它影响重写，如下例所示：

```typescript
class Base {
  foo(p: "1"): string { return "42" }
}
class Derived extends Base {
  override foo(p: string): "1" { return "1" }
}
// Type "1" <: string

let base: Base = new Derived
let result: string = base.foo("1")
/* Argument "1" (value) is compatible to type "1" and to type string in
   the overridden method.
   Function result of type string accepts "1" (value) of literal type "1" */
```

Literal type `null` (see Literal Types) is a subtype and a supertype to itself. Similarly, literal type `undefined` is a subtype and a supertype to itself.

字面量类型 `null`（参见字面量类型）是其自身的子类型和超类型。类似地，字面量类型 `undefined` 也是其自身的子类型和超类型。

### 15.2.4 Subtyping for Tuple Types (元组类型的子类型关系)

Any tuple type is a subtype of type `Tuple` (see Type Tuple). Tuple type `T(P1, ..., Pn)` is a subtype of type `S(P1, ..., Pm)`, where `n >= m`. I.e., a tuple type is a subtype of a tuple type with fewer identical constituent types (Type Identity).

任何元组类型都是 `Tuple` 类型（参见类型 Tuple）的子类型。元组类型 `T(P1, ..., Pn)` 是类型 `S(P1, ..., Pm)` 的子类型，其中 `n >= m`。即，元组类型是具有更少相同组成类型（类型同一性）的元组类型的子类型。

```typescript
function foo(t1: [number], t2: [string, number]) {
  let a: [] = t1 // OK
  let b: [string] = t2 // OK

  t1 = t2 // Compile-time error
  t2 = t1 // Compile-time error

  let d: [string, number, boolean] = ["a", 1, true]
  let t2 = d // OK
  let d = t2 // Compile-time error
}
```

### 15.2.5 Subtyping for Union Types (联合类型的子类型关系)

A union type `U` participates in a subtyping relationship (see Subtyping) in the following cases:

联合类型 `U` 在以下情况下参与子类型关系（参见子类型关系）：

1. Union type `U(U1 | ... | Un)` is a subtype of type `T` if each `Ui` is a subtype of `T`.

1. 联合类型 `U(U1 | ... | Un)` 是类型 `T` 的子类型，如果每个 `Ui` 都是 `T` 的子类型。

```typescript
let s1: "1" | "2" = "1"
let s2: string = s1 // OK

let a: string | number | boolean = "abc"
let b: string | number = 42
a = b // OK
b = a // Compile-time error, boolean is absent in b

class Base {}
class Derived1 extends Base {}
class Derived2 extends Base {}

let x: Base = ...
let y: Derived1 | Derived2 = ...

x = y // OK, both Derived1 and Derived2 are subtypes of Base
y = x // Compile-time error
```

2. Type `T` is a subtype of union type `U(U1 | ... | Un)` if for some `i`, `T` is a subtype of `Ui`.

2. 类型 `T` 是联合类型 `U(U1 | ... | Un)` 的子类型，如果存在某个 `i` 使得 `T` 是 `Ui` 的子类型。

```typescript
let u: number | string = 1 // OK
u = "aa"   // OK
u = 1.0    // OK, 1.0 is of type number (double)
u = 1      // Compile-time error, type int is not a subtype of number
u = true   // Compile-time error
```

> **Note (注意):** If union type normalization produces a single type, then this type is used instead of the initial set of union types.

> **注意：** 如果联合类型规范化产生单一类型，则使用该类型代替初始的联合类型集合。

```typescript
let u: "abc" | "cde" | string // type of u is string
```

> **Note (注意):** A case of two union types is clarified as follows: union type `U2(U2_1 | ... | U2_n)` is a subtype of union type `U1(U1_1 | ... | U1_m)` if Step 1 applies first, followed by Step 2 applied to every type of `U2`.

> **注意：** 两个联合类型的情况说明如下：联合类型 `U2(U2_1 | ... | U2_n)` 是联合类型 `U1(U1_1 | ... | U1_m)` 的子类型，如果先应用步骤1，然后对 `U2` 的每个类型应用步骤2。

```typescript
class T1 {}
class T2 {}
class T3 extends T1 {} // T3 <: T1
class T4 extends T2 {} // T4 <: T2
class T5 {}

type U1 = T1 | T2
type U2 = T3 | T4 | T5

function foo(u1: U1, u2: U2) {
  u1 = u2
  // step 1. U2 to be a subtype of U1 iff T3 <: U1 and T4 <: U1 and T5 <: U1
  // step 2.
  // T3 to be a subtype of T1 or T2 - T1 true
  // T4 to be a subtype of T1 or T2 - T2 true
  // T5 to be a subtype of T1 or T2 - false for both
  // Compile-time error as a result
}
```

### 15.2.6 Subtyping for Function Types (函数类型的子类型关系)

Function type `F` with parameters `FP1, ..., FPm`, rest parameter `FPrest` (if present) and return type `FR` is a subtype of function type `S` with parameters `SP1, ..., SPn`, rest parameter `SPrest` (if present) and return type `SR` if all of the following conditions are met:

函数类型 `F`（参数为 `FP1, ..., FPm`，可变参数 `FPrest`（如果存在）和返回类型 `FR`）是函数类型 `S`（参数为 `SP1, ..., SPn`，可变参数 `SPrest`（如果存在）和返回类型 `SR`）的子类型，如果满足以下所有条件：

- Number of optional and required parameters of `F` (`m`) is equal or less than number of optional and required parameters of `S` (`n`).
- Number of required parameters of `F` is equal or less than number of required parameters of `S`.
- If the rest parameter `FPrest` is present then `SPrest` is present.
- For each `i <= m`, type of `SPi` is a subtype of type of `FPi`.
- If the rest parameter `FPrest` is present:
  - For each `i > m`, parameter type `SP` must be a subtype of the element type of type of `FPrest`.
  - Type of `SPrest` should be a subtype of type of `FPrest`.
- The resultant type `FR` is a subtype of `SR`.

- `F` 的可选和必需参数数量（`m`）等于或小于 `S` 的可选和必需参数数量（`n`）。
- `F` 的必需参数数量等于或小于 `S` 的必需参数数量。
- 如果可变参数 `FPrest` 存在，则 `SPrest` 也存在。
- 对于每个 `i <= m`，`SPi` 的类型是 `FPi` 类型的子类型。
- 如果可变参数 `FPrest` 存在：对于每个 `i > m`，参数类型 `SP` 必须是 `FPrest` 类型元素类型的子类型；`SPrest` 的类型应当是 `FPrest` 类型的子类型。
- 结果类型 `FR` 是 `SR` 的子类型。

```typescript
class Base {}
class Derived extends Base {}

function check(
  bb: (p: Base) => Base,
  bd: (p: Base) => Derived,
  db: (p: Derived) => Base,
  dd: (p: Derived) => Derived
) {
  bb = bd
  /* OK: identical parameter types, and covariant return type */
  bb = dd
  /* compile-time error, parameter types are not contravariant */
  db = bd
  /* OK: contravariant parameter types, and covariant return type */

  let f: (p: Base, n: number) => Base = bb
  /* OK: subtype has less parameters */

  let g: () => Base = bb
  /* compile-time error, less parameters than expected */
}

let foo: (x?: number, y?: string) => void = (): void => {} // OK: m <= n
foo = (p?: number): void => {}           // OK: m <= n
foo = (p1?: number, p2?: string): void => {} // OK: identical types
foo = (p: number): void => {}
// Compile-time error, 1st parameter in type is optional but mandatory in lambda
```

### 15.2.7 Subtyping for Fixed-Size Array Types (定长数组类型的子类型关系)

If a fixed-size array contains elements of reference types (see Reference Types), then the subtyping of elements is based on the subtyping of element types. It is formally described as follows: `FixedSize<B> <: FixedSize<A>` if `B <: A`.

如果定长数组包含引用类型的元素（参见引用类型），则元素的子类型关系基于元素类型的子类型关系。形式化描述为：`FixedSize<B> <: FixedSize<A>`，如果 `B <: A`。

```typescript
let x: FixedArray<string> = ["aa", "bb", "cc"]
let y: FixedArray<Object> = x // OK, as string <: Object
x = y // Compile-time error
```

The subtyping allows array assignments that can cause an `ArrayStoreError` at runtime. Type safety is ensured by runtime checks performed by the runtime system:

子类型关系允许的数组赋值可能导致运行时 `ArrayStoreError`。类型安全由运行时系统执行运行时检查来保证：

```typescript
class C {}
class D extends C {}

function foo(ca: FixedArray<C>) {
  ca[0] = new C() // ArrayStoreError if ca refers to FixedArray<D>
}

let da: FixedArray<D> = [new D()]
foo(da) // leads to runtime error in foo
```

### 15.2.8 Subtyping for Intersection Types (交叉类型的子类型关系)

Intersection type `I` defined as `(I1 & ... & In)` is a subtype of type `T` if `Ii` is a subtype of `T` for some `i`. Type `T` is a subtype of intersection type `(I1 & ... & In)` if `T` is a subtype of each `Ii`.

定义为 `(I1 & ... & In)` 的交叉类型 `I` 是类型 `T` 的子类型，如果某个 `Ii` 是 `T` 的子类型。类型 `T` 是交叉类型 `(I1 & ... & In)` 的子类型，如果 `T` 是每个 `Ii` 的子类型。

### 15.2.9 Subtyping for Difference Types (差集类型的子类型关系)

Difference type `A - B` is a subtype of `T` if `A` is a subtype of `T`. Type `T` is a subtype of the difference type `A - B` if `T` is a subtype of `A`, and no value belongs both to `T` and `B` (i.e., `T & B = never`).

差集类型 `A - B` 是 `T` 的子类型，如果 `A` 是 `T` 的子类型。类型 `T` 是差集类型 `A - B` 的子类型，如果 `T` 是 `A` 的子类型，且没有值同时属于 `T` 和 `B`（即 `T & B = never`）。


---

## 15.3 Type Identity (类型同一性)

Identity relation between two types means that the types are indistinguishable. Identity relation is symmetric and transitive. Identity relation for types `A` and `B` is defined as follows:

两个类型之间的同一性关系意味着这两个类型是不可区分的。同一性关系是对称的和传递的。类型 `A` 和 `B` 之间的同一性关系定义如下：

- Array types `A = T1[]` and `B = Array<T2>` are identical if `T1` and `T2` are identical.
- Tuple types `A = [T1, T2, ..., Tn]` and `B = [U1, U2, ..., Um]` are identical on condition that:
  - `n` is equal to `m`, i.e., the types have the same number of elements;
  - Every `Ti` is identical to `Ui` for any `i` in `1..n`.
- Union types `A = T1 | T2 | ... | Tn` and `B = U1 | U2 | ... | Um` are identical on condition that:
  - `n` is equal to `m`, i.e., the types have the same number of elements;
  - `Ui` in `U` undergoes a permutation after which every `Ti` is identical to `Ui` for any `i` in `1..n`.
- Types `A` and `B` are identical if `A` is a subtype of `B` (`A<:B`), and `B` is at the same time a subtype of `A` (`A:>B`).

- 数组类型 `A = T1[]` 和 `B = Array<T2>` 如果 `T1` 和 `T2` 相同则是同一的。
- 元组类型 `A = [T1, T2, ..., Tn]` 和 `B = [U1, U2, ..., Um]` 在以下条件下是同一的：`n` 等于 `m`，即类型具有相同数量的元素；对于 `1..n` 中的任何 `i`，每个 `Ti` 与 `Ui` 相同。
- 联合类型 `A = T1 | T2 | ... | Tn` 和 `B = U1 | U2 | ... | Um` 在以下条件下是同一的：`n` 等于 `m`，即类型具有相同数量的元素；`U` 中的 `Ui` 经过排列后，`1..n` 中的每个 `Ti` 与 `Ui` 相同。
- 如果 `A` 是 `B` 的子类型（`A<:B`），且 `B` 同时也是 `A` 的子类型（`A:>B`），则类型 `A` 和 `B` 是同一的。

> **Note (注意):** Type Alias Declaration creates no new type but only a new name for the existing type. A type alias is indistinguishable from its base type.

> **注意：** 类型别名声明不创建新类型，而只是为现有类型创建新名称。类型别名与其基础类型不可区分。

> **Note (注意):** If a generic class or an interface has a type parameter `T` while its method has its own type parameter `T`, then the two types are different and unrelated.

> **注意：** 如果泛型类或接口有类型参数 `T`，而其方法也有自己的类型参数 `T`，则这两个类型是不同的且互不相关的。

```typescript
class A<T> {
  data: T
  constructor(p: T) { this.data = p } // OK, as here T is a class type parameter
  method<T>(p: T) {
    this.data = p // Compile-time error as T of the class is different from T of the method
  }
}
```

---

## 15.4 Assignability (可赋值性)

Type `T1` is assignable to type `T2` if:

类型 `T1` 可赋值给类型 `T2`，如果：

- `T1` is a subtype of `T2` (see Subtyping); or
- Implicit conversion (see Implicit Conversions) is present that allows converting a value of type `T1` to type `T2`.

- `T1` 是 `T2` 的子类型（参见子类型关系）；或者
- 存在隐式转换（参见隐式转换）允许将类型 `T1` 的值转换为类型 `T2`。

Assignability relationship is asymmetric, i.e., that `T1` is assignable to `T2` does not imply that `T2` is assignable to type `T1`.

可赋值性关系是非对称的，即 `T1` 可赋值给 `T2` 并不意味着 `T2` 可赋值给类型 `T1`。

---

## 15.5 Invariance, Covariance and Contravariance (不变性、协变和逆变)

Variance is how subtyping between types relates to subtyping between derived types, including generic types (see Generics), member signatures of generic types (type of parameters, return type), and overriding entities (see Override-Compatible Signatures). Variance can be of three kinds:

型变是指类型之间的子类型关系如何与派生类型之间的子类型关系相关联，包括泛型类型（参见泛型）、泛型类型的成员签名（参数类型、返回类型）和重写实体（参见重写兼容签名）。型变有三种：

- Covariance (协变)；
- Contravariance (逆变)；以及
- Invariance (不变性)。

Covariance means it is possible to use a type which is more specific than originally specified. Contravariance means it is possible to use a type which is more general than originally specified. Invariance means it is only possible to use the original type, i.e., there is no subtyping for derived types.

协变意味着可以使用比最初指定的更具体的类型。逆变意味着可以使用比最初指定的更一般的类型。不变性意味着只能使用原始类型，即派生类型之间没有子类型关系。

```typescript
class Base {
  method_one(p: Base): Base {}
  method_two(p: Derived): Base {}
  method_three(p: Derived): Derived {}
}
```

Then the code below is valid:

那么以下代码是有效的：

```typescript
class Derived extends Base {
  // invariance: parameter type and return type are unchanged
  override method_one(p: Base): Base {}

  // covariance for the return type: Derived is a subtype of Base
  override method_two(p: Derived): Derived {}

  // contravariance for parameter types: Base is a supertype for Derived
  override method_three(p: Base): Derived {}
}
```

On the contrary, the following code causes compile-time errors:

相反，以下代码会导致编译时错误：

```typescript
class Derived extends Base {
  // covariance for parameter types is prohibited
  override method_one(p: Derived): Base {}

  // contravariance for the return type is prohibited
  override method_three(p: Derived): Base {}
}
```

---

## 15.6 Compatibility of Call Arguments (调用参数的兼容性)

The following semantic checks must be performed to arguments from the left to the right when checking the validity of any function, method, constructor, or lambda call:

在检查任何函数、方法、构造函数或 lambda 调用的有效性时，必须从左到右对参数执行以下语义检查：

**Step 1 (步骤1):** All arguments in the form of a spread expression (see Spread Expression) that spreads an array literal (see Array Literal) are to be linearized recursively to ensure that no spread expression of that form remains at the call site.

**步骤1：** 所有以展开表达式（参见展开表达式）形式展开数组字面量（参见数组字面量）的参数将被递归地线性化，以确保调用点不再有该形式的展开表达式。

**Step 2 (步骤2):** The following checks are performed on all arguments from left to right, starting from `arg_pos = 1` and `par_pos = 1`:

**步骤2：** 从 `arg_pos = 1` 和 `par_pos = 1` 开始，从左到右对所有参数执行以下检查：

```
if parameter at position par_pos is of non-rest form then
  if T arg_pos <: T par_pos then
    increment arg_pos and par_pos
  else
    a compile-time error occurs, exit Step 2
else // parameter is of rest form (see Rest Parameter)
  if parameter is of rest_array_form then
    if argument is a spread expression of an array of some type U
       and U <: T rest_array_type then
      increment arg_pos
    else if T arg_pos <: T rest_array_type then
      increment arg_pos
    else
      increment par_pos
  else // parameter is of rest_tuple_form
    for rest_tuple_pos in 1 .. rest_tuple_types.count do
      if T arg_pos <: T rest_tuple_pos then
        increment arg_pos and rest_tuple_pos
      else if rest_tuple_pos < rest_tuple_types.count then
        increment rest_tuple_pos
      else
        a compile-time error occurs, exit Step 2
      end
    increment par_pos
  end
end
```

```typescript
function call(...p: Object[]) {}
call(...[1, "str", true], ...[123]) // Initial call form
call(1, "str", true, 123)           // To be unfolded into the form with
                                    // no spread expressions

let arr: number[] = [1, 2, 3]
tricky_call(...arr) // Type number is assignable to Object, and a new
                    // array of type Object[] is created from elements
                    // of the array of numbers

function tricky_call(...p: Object[]) {
  p[0] = true
  console.log("Initial array: ", arr)
  console.log("Parameter array: ", p)
}

function foo1(p: Object) {}
foo1(1) // Type of 1 must be assignable to Object, p becomes 1

function foo2(...p: Object[]) {}
foo2(1, "111") // Types of 1 and "111" must be assignable to Object
               // p becomes array [1, "111"]

function foo31(...p: (number | string)[]) {}
foo31(...[1, "111"]) // Type of array literal [1, "111"] must be assignable to
                     // (number|string)[], p becomes array [1, "111"]

function foo32(...p: [number, string]) {}
foo32(...[1, "111"]) // Types of 1 and "111" must be assignable to number
                     // and string accordingly, p becomes tuple [1, "111"]

function foo4(...p: number[]) {}
foo4(1, ...[2, 3]) // p becomes array [1, 2, 3]
```


---

## 15.7 Type Inference (类型推断)

ArkTS supports strong typing but allows not to burden a programmer with the task of specifying type annotations everywhere. A smart compiler can infer types of some entities and expressions from the surrounding context. This technique called type inference allows keeping type safety and program code readability, doing less typing, and focusing on business logic.

ArkTS 支持强类型，但允许程序员不必在所有地方都指定类型注解。智能编译器可以从周围上下文推断某些实体和表达式的类型。这种称为类型推断的技术可以在保持类型安全和程序代码可读性的同时减少类型书写，使开发者专注于业务逻辑。

Type inference is applied by the compiler in the following contexts:

编译器在以下上下文中应用类型推断：

- Type Inference for Constant Expressions (常量表达式的类型推断)；
- Variable and constant declarations, see Type Inference from Initializer (变量和常量声明，参见从初始化器推断类型)；
- Implicit generic instantiations (see Implicit Generic Instantiations) (隐式泛型实例化（参见隐式泛型实例化）)；
- Function, method or lambda return type, see Return Type Inference (函数、方法或 lambda 返回类型，参见返回类型推断)；
- Lambda expression parameter type, see Lambda Signature (Lambda 表达式参数类型，参见 Lambda 签名)；
- Array literal type inference (数组字面量类型推断)；
- Object literal type inference (see Object Literal) (对象字面量类型推断（参见对象字面量）)；
- Smart casts, see Smart Casts and Smart Types (智能类型转换（参见智能转换和智能类型）)。

### 15.7.1 Type Inference for Constant Expressions (常量表达式的类型推断)

The type of a constant expression (see Constant Expressions) is first inferred from the context, if the context allows. The following contexts allow inference:

常量表达式（参见常量表达式）的类型首先从上下文推断（如果上下文允许）。以下上下文允许推断：

- Assignment-like Contexts (类赋值上下文)；
- Cast Expression context (强制转换表达式上下文)。

If context does not allow the type to be inferred, the value type is set as follows (see Specifics of Constant Expressions Evaluation for detail):

如果上下文不允许推断类型，则值类型按如下方式设置（详见常量表达式求值的特性）：

- `int` for an integer constant expression if its value can be represented by a 32-bit number;
- `long` for an integer constant expression if its value can be represented by a 64-bit number;
- `double` or `float` for a floating-point constant expression.

- 如果整数常量表达式的值可以用 32 位数表示，则为 `int`；
- 如果整数常量表达式的值可以用 64 位数表示，则为 `long`；
- 浮点常量表达式为 `double` 或 `float`。

Type inference is used only where the target type is one of the following:

类型推断仅在目标类型为以下之一时使用：

- **Case 1 (情况1):** Numeric type (see Numeric Types); or
- **Case 2 (情况2):** Union type (see Union Types) containing at least one numeric type.

- **情况1：** 数值类型（参见数值类型）；或者
- **情况2：** 包含至少一种数值类型的联合类型（参见联合类型）。

**Case 1: Target type is a numeric type (情况1：目标类型是数值类型)**

Where a target type is numeric, the type of a constant expression is inferred from the target type and the value of the const expression, if one of following conditions is met:

当目标类型为数值类型时，如果满足以下条件之一，常量表达式的类型从目标类型和常量表达式的值推断：

1. Target type is equal to or larger than the value default type; or
2. Value is an integer value that fits into the range of the target type.

1. 目标类型等于或大于值的默认类型；或者
2. 值是适合目标类型范围的整数值。

> **Note (注意):** If target type is a union type that contains no numeric type, then the default type of the literal is used. The following code is valid as numeric types are subtypes of `Object`:

> **注意：** 如果目标类型是不包含数值类型的联合类型，则使用字面量的默认类型。以下代码是有效的，因为数值类型是 `Object` 的子类型：

```typescript
let x: Object | string = 1   // OK, instance of type int is assigned to x
x = 1.0 // OK, instance of type double is assigned to x
```

### 15.7.2 Return Type Inference (返回类型推断)

A missing function, method, getter, or lambda return type can be inferred from the function, method, getter, or lambda body. A compile-time error occurs if return type is missing from a native function (see Native Functions).

缺失的函数、方法、getter 或 lambda 返回类型可以从函数、方法、getter 或 lambda 体中推断。如果原生函数（参见原生函数）缺少返回类型，则发生编译时错误。

The current version of ArkTS allows inferring return types at least under the following conditions:

当前版本的 ArkTS 至少在以下条件下允许推断返回类型：

- If there is no return statement, or if all return statements have no expressions, then the return type is `void`. It effectively implies that a call returns the value `undefined`.
- If there are `k` return statements (where `k` >= 1) with the identical type expression `R`, then `R` is the return type.
- If there are `k` return statements (where `k` >= 2) with expressions of types `T1, ..., Tk`, then the return type is the normalized union type (`T1 | ... | Tk`). If at least one return statement has no expression, then type `undefined` is added to the return type union.
- If a lambda body contains no return statement but at least one throw statement, then the lambda return type is `never`.
- If a function, method, or lambda is async, and the inferred return type `T` is not `Promise`, then the return type is assumed to be `Promise<T>`.

- 如果没有 return 语句，或者所有 return 语句都没有表达式，则返回类型为 `void`。这实际上意味着调用返回值 `undefined`。
- 如果有 `k` 个（`k` >= 1）return 语句具有相同类型的表达式 `R`，则 `R` 为返回类型。
- 如果有 `k` 个（`k` >= 2）return 语句具有类型为 `T1, ..., Tk` 的表达式，则返回类型为规范化的联合类型（`T1 | ... | Tk`）。如果至少一个 return 语句没有表达式，则将 `undefined` 加入返回类型联合。
- 如果 lambda 体不包含 return 语句但至少包含一个 throw 语句，则 lambda 返回类型为 `never`。
- 如果函数、方法或 lambda 是 async 的，且推断的返回类型 `T` 不是 `Promise`，则假定返回类型为 `Promise<T>`。

```typescript
// Explicit return type
function foo(): string { return "foo" }

// Implicit return type inferred as string
function goo() { return "goo" }

class Base {}
class Derived1 extends Base {}
class Derived2 extends Base {}

function bar(condition: boolean) {
  if (condition)
    return new Derived1()
  else
    return new Derived2()
}
// Return type of bar will be Derived1|Derived2 union type

function boo(condition: boolean) {
  if (condition) return 1
}
// Compile-time error as there is an execution path with no return
```

Smart types can appear in the process of return type inference. A compile-time error occurs if an inferred return type is a Type Expression that cannot be expressed in ArkTS:

智能类型可以出现在返回类型推断过程中。如果推断的返回类型是无法在 ArkTS 中表示的类型表达式，则发生编译时错误：

```typescript
class C{}
interface I {}
class D extends C implements I {}

function foo(c: C) {
  return c instanceof I ? c : new D() // Compile-time error, inferred type is C & I
}
```


---

## 15.8 Smart Casts and Smart Types (智能转换和智能类型)

ArkTS uses the concept of smart casts, meaning that in some cases the compiler can implicitly cast a value of a variable to a type which is more specific than the declared type of the variable. The more specific type is called smart type. Smart casts allow keeping type safety, require less typing from programmer and improve performance.

ArkTS 使用智能转换的概念，即在某些情况下编译器可以隐式地将变量的值转换为其声明类型的更具体的类型。更具体的类型称为智能类型。智能转换可以在保持类型安全的同时减少程序员的类型书写，并提高性能。

Smart casts are applied to local variables and parameters, except those that are captured and modified in lambdas.

智能转换应用于局部变量和参数，但在 lambda 中被捕获和修改的除外。

> **Note (注意):** Smart casts are not applied to global variables and class fields, as it is difficult to track their values.

> **注意：** 智能转换不应用于全局变量和类字段，因为很难跟踪它们的值。

A variable has a single declared type, and can have different smart types in different contexts. A smart type of variable is always a subtype of its declared type. Smart type is used by the compiler each time the value of a variable is read. It is never used when a variable value is changed.

变量只有一个声明类型，但在不同上下文中可以有不同的智能类型。变量的智能类型始终是其声明类型的子类型。编译器在每次读取变量值时使用智能类型。修改变量值时不使用智能类型。

```typescript
class C {}
class D extends C {
  foo() {}
}

function bar(c: C) {
  if (c instanceof D) {
    c.foo() // OK, here smart type of c is D, foo is safely called
  }
  c.foo() // Compile-time error, c does not have method foo
  (c as D).foo() // no compile-time error, can throw runtime error
}
```

The compiler uses data-flow analysis based on Control-flow Graph to compute smart types. The following language features influence the computation:

编译器使用基于控制流图的数据流分析来计算智能类型。以下语言特性影响计算：

- Variable declarations (变量声明)；
- Variable assignments (变量赋值，变量初始化被视为变量声明与赋值的组合)；
- instanceof Expression with variables (带变量的 instanceof 表达式)；
- Conditional statements and conditional expressions that include Equality Expressions, typeof checks, and Extended Conditional Expressions (包含相等表达式、typeof 检查和扩展条件表达式的条件语句和条件表达式)；
- Loop Statements (循环语句)。

A smart type usually takes the form of a Type Expression that can contain types not otherwise represented in ArkTS, namely: Intersection Types (交叉类型) and Difference Types (差集类型)。

### 15.8.1 Type Expression (类型表达式)

The type of an entity is conventionally defined as the set of values an entity can take, and the set of operators applicable to that entity. Two types with equal sets of values and operators are considered equal irrespective of a syntactic form used to denote the types. However, in some cases it is useful to distinguish between equal types with different representation or syntactic form.

实体的类型通常定义为实体可以取的值的集合，以及适用于该实体的操作符集合。具有相同值集合和操作符集合的两个类型被视为相等，无论用于表示类型的语法形式如何。然而，在某些情况下，区分具有不同表示或语法形式的相等类型是有用的。

The term type expression is used below as notation that consists of type names and operators on types, namely: `'|'` for union operator, `'&'` for intersection operator, `'-'` for difference operator. Computing smart types is the process of creating, evaluating, and simplifying type expressions.

下文中术语"类型表达式"用作由类型名称和类型上的操作符组成的表示法。计算智能类型是创建、求值和简化类型表达式的过程。

> **Note (注意):** Intersection types and difference types are semantic (not syntactic notions) that cannot be represented in ArkTS.

> **注意：** 交叉类型和差集类型是语义概念（不是语法概念），无法在 ArkTS 中直接表示。

### 15.8.2 Intersection Types (交叉类型)

An intersection type is a type created from other types by using the intersection operator `'&'`. The values of intersection type `A & B` are all values that belong to both `A` and `B`. Intersection types cannot be expressed directly in ArkTS. Instead, they appear as smart types of variables:

交叉类型是通过使用交叉操作符 `'&'` 从其他类型创建的类型。交叉类型 `A & B` 的值是同时属于 `A` 和 `B` 的所有值。交叉类型无法在 ArkTS 中直接表示。它们作为变量的智能类型出现：

```typescript
class C {
  foo() {}
}
interface I {
  bar(): void
}

function test(i: I) {
  if (i instanceof C) {
    // smart type of i here is I & subtype of C
    i.foo() // OK
    i.bar() // OK
  }
}
```

### 15.8.3 Difference Types (差集类型)

A difference type is a type created from two other types by a subtraction operation, i.e., by using the operator `'-'`. The values of the difference type `A - B` are all values that belong to type `A` but not to type `B`. Difference types in ArkTS cannot be expressed directly. They appear as smart types of variables:

差集类型是通过减法操作从两个其他类型创建的类型，即使用操作符 `'-'`。差集类型 `A - B` 的值是属于类型 `A` 但不属于类型 `B` 的所有值。ArkTS 中的差集类型无法直接表示：

```typescript
function foo(x: string | undefined): number {
  if (x == undefined) {
    return 0
  } else {
    // smart type of x here is (string | undefined - undefined) = string
    return x.length
  }
}
```

### 15.8.4 Computing Smart Types (计算智能类型)

Computing smart types is based on must-alias sets. Two maps are used to specify a context `(l, s)`, where: `l: V -> L` maps variables to must-alias sets, and `s: L -> T` maps must-alias sets to smart types.

计算智能类型基于必须别名集合。使用两个映射来指定上下文 `(l, s)`：`l: V -> L` 将变量映射到必须别名集合，`s: L -> T` 将必须别名集合映射到智能类型。

Contexts are computed in relation to nodes of Control-flow Graph. CFG contains the following kinds of nodes:

上下文是相对于控制流图的节点计算的。CFG 包含以下类型的节点：

- Nodes for expressions that have results assigned to variables (将结果赋给变量的表达式节点)；
- Branching nodes that have true and false branches (具有真分支和假分支的分支节点)；
- Assuming nodes that have an assumed condition specified (具有假定条件的假设节点)；
- Backedge nodes that mark the transfer of control from the end point of a loop to its start point (标记从循环端点到起始点控制转移的后向边节点)。

**At a variable declaration `let v: T` (在变量声明时):** `l(v) := {v}`; `s(l(v)) := {T}`.

**In an assignment `v = e` (在变量赋值时):** If `e` is a variable, aliases are merged. Otherwise, `l'(v) := {v}` and `s'(l'(v)) := N(T(e))`.

**Maps evaluation at an assumption node (假设节点处的映射求值):**

| Branching on (分支条件) | Positive Branch (正分支) | Negative Branch (负分支) |
|---|---|---|
| `v instanceof A` | `s'(l(v)) := s(l(v)) & A` | `s'(l(v)) := s(l(v)) - A` |
| `v === str` (string literal) | `s'(l(v)) := str` | `s'(l(v)) := s(l(v)) - str` |
| `v === undefined` | `s'(l(v)) := undefined` | `s'(l(v)) := s(l(v)) - undefined` |
| `v === null` | `s'(l(v)) := null` | `s'(l(v)) := s(l(v)) - null` |
| `v == undefined` | `s'(l(v)) := undefined \| null` | `s'(l(v)) := s(l(v)) - undefined - null` |
| `v == null` | `s'(l(v)) := null \| undefined` | `s'(l(v)) := s(l(v)) - undefined - null` |
| `v === ec` (enum constant) | `s'(l(v)) := N(ec)` | `s'(l(v)) := s(l(v))` |
| `typeof v === str` | `s'(l(v)) := s(l(v)) & T` | `s'(l(v)) := s(l(v)) - T` |
| `v === e` (any expr) | If `e` is variable `w`: merge aliases. Otherwise: `s'(l'(v)) = s(l(v)) & N(T(e))` | No special handling |
| No change `v` (truthiness) | `s'(l(v)) := s(l(v)) - (null \| undefined \| "")` | `s'(l(v)) := s(l(v)) & T` |

For `typeof v === str`, type `T` is evaluated based on the value of `str`:

对于 `typeof v === str`，类型 `T` 根据以下 `str` 的值求值：

| Value of `str` | Type of `T` |
|---|---|
| `"boolean"` | `boolean` |
| `"string"` | `string` |
| `"bigint"` | `bigint` |
| `"char"` | `char` |
| `"undefined"` | `undefined` |
| A numeric type name | The same numeric type |
| `"object"` | `(Object - non-object types) \| null` |

**At a node joining two CFG branches (在合并两个 CFG 分支的节点处):** `l'(v) := l1(v) intersect l2(v)`, `s'(l'(v)) := s1(l1(v)) | s2(l2(v))`.

**At each backedge node (在每个后向边节点处):** `l'(m) := {m}`, `s'(l'(m)) := {T}` (declared type of `m`).

### 15.8.5 Control-flow Graph (控制流图)

Computing smart types based on control-flow graph that describes the possible evaluation paths of a function body (graphs are intraprocedural). TBD: Describe how each language construct is translated to a CFG fragment.

基于控制流图计算智能类型，控制流图描述了函数体的可能求值路径（图是过程内的）。待定：描述每种语言构造如何转换为 CFG 片段。

### 15.8.6 Type Expression Simplification (类型表达式简化)

The following table summarizes type expression simplification transformations:

下表总结了类型表达式简化转换：

| Transformation (转换) | Initial (初始) | Simplified (简化后) |
|---|---|---|
| Associativity of `'&'` | `(A&B)&C` | `A&(B&C)` |
| Commutativity of `'&'` | `A&B` | `B&A` |
| Subtyping `A<:B` with `'&'` | `A&B` | `A` |
| | `A&never` | `never` |
| | `A&Any` | `A` |
| Associativity of `'\|'` | `(A\|B)\|C` | `A\|(B\|C)` |
| Commutativity of `'\|'` | `A\|B` | `B\|A` |
| Subtyping `A<:B` with `'\|'` | `A\|B` | `B` |
| | `A\|never` | `A` |
| | `A\|Any` | `Any` |
| Difference with `never` | `A-never` | `A` |
| Subtyping `A<:B` with `'-'` | `A-B` | `never` |
| | `A-Any` | `never` |
| | `(B-A)\|A` | `B` |
| | `(A-B)&B` | `never` |
| Other | `(A&B)-C` | `(A-C)&(B-C)` |
| | `(A\|B)&C` | `(A&C)\|(B&C)` |
| | `(A\|B)-C` | `(A-C)\|(B-C)` |
| | `(A-B)-C` | `A-(B\|C)` |

Additional simplifications: (1) If `A` and `B` are unrelated classes, `A&B = never`, `A-B = A`. (2) If `A` is a final class not implementing `I`, `A&I = never`. (3) If `U` is `never` or `undefined`, `A&U = never`, `A-U = A`.

额外简化：(1) 如果 `A` 和 `B` 是不相关的类，`A&B = never`，`A-B = A`。(2) 如果 `A` 是不实现 `I` 的 final 类，`A&I = never`。(3) 如果 `U` 是 `never` 或 `undefined`，`A&U = never`，`A-U = A`。

### 15.8.7 Smart Cast Examples (智能转换示例)

```typescript
function boo() {
  let a: number | string = 42
  a ++ // Smart type of a is number
}

class Base {}
class Derived extends Base { method() {} }

function goo() {
  let b: Base = new Derived
  b.method() // Smart type of b is Derived
}

class Base2 { method() { console.log("Base") }; }
class Derived2 extends Base2 { method() { console.log("Derived") }; }

function foo(b: Base2 | null, d: Derived2 | undefined) {
  if (b instanceof Base2) {
    b.method()
  }
  if (d != undefined) {
    d.method()
  }
}
```

Overloading can cause tricky situations when a smart type results in calling an entity that suits the smart type rather than a declared type of an argument:

当智能类型导致调用适合智能类型而非参数声明类型的实体时，重载可能导致棘手的情况：

```typescript
class Base3 {b = 1}
class Derived3 extends Base3{d = 2}

function fooBase(p: Base3) {}
function fooDerived(p: Derived3) {}

overload foo { fooDerived, fooBase }

function too() {
  let a: Base3 = new Base3
  foo(a) // fooBase will be called
  let b: Base3 = new Derived3
  foo(b) // as smart type of b is Derived3, fooDerived will be called
}
```


---

## 15.9 Overriding (重写)

Method overriding is the language feature closely connected with inheritance. It allows a subclass or a subinterface to offer a specific implementation of a method already defined in its supertype optionally with modified signature. The actual method to be called is determined at runtime based on object type. Thus, overriding is related to runtime polymorphism.

方法重写是与继承密切相关的语言特性。它允许子类或子接口为其超类型中已定义的方法提供特定的实现，可以选择性地修改签名。实际调用的方法在运行时根据对象类型确定。因此，重写与运行时多态相关。

> **Note (注意):** Overriding does not apply to constructors. ArkTS uses the override-compatibility rule to check the correctness of overriding.

> **注意：** 重写不适用于构造函数。ArkTS 使用重写兼容性规则来检查重写的正确性。

### 15.9.1 Overriding in Classes (类中的重写)

Only accessible methods are subjected to overriding. An overriding method can retain access modifier of a method from a superclass or a superinterface, or change `protected` for `public`. Otherwise, a compile-time error occurs.

只有可访问的方法才会被重写。重写方法可以保留超类或超接口中方法的访问修饰符，或将 `protected` 改为 `public`。否则，将发生编译时错误。

```typescript
class Base {
  public public_member() {}
  protected protected_member() {}
  private private_member() {}
}

interface Interface {
  public_member() // All members are public in interfaces
  private private_member() {} // Except private methods with default implementation
}

class Derived extends Base implements Interface {
  public override public_member() {}
  public override protected_member() {}
  override private_member() {} // Compile-time error, private not accessible
  private_member() {} // Correct new method declaration, not related to Base's
}
```

If an instance method is defined or inherited by a subclass with the same name as the instance method in a superclass or superinterface:

如果子类定义或继承了与超类或超接口中实例方法同名的方法：

- If signatures are not override-compatible but effective signatures after type erasure are, then a compile-time error occurs.
- If signatures are override-compatible, then the method overrides.
- Otherwise, Implicit Method Overloading is used.

- 如果签名不是重写兼容的但类型擦除后的有效签名是，则发生编译时错误。
- 如果签名是重写兼容的，则方法被重写。
- 否则，使用隐式方法重载。

```typescript
class Base {
  method_1() {}
  method_2(p: number) {}
}
class Derived extends Base {
  override method_1() {} // overriding
  override method_2(p: string) {} // Compile-time error, not override-compatible
}
```

A single method in a subclass can override several methods of a superclass:

子类中的单个方法可以重写超类的多个方法：

```typescript
class B {}
class C {
  foo(a: A) {}
  foo(b: B) {}
}
class D extends C {
  foo(o: Object) { console.log("foo in D")}
}

let c: C = new D()
c.foo(new A()) // output: foo in D
c.foo(new B()) // output: foo in D
```

### 15.9.2 Overriding in Interfaces (接口中的重写)

If a method is defined in a subinterface with the same name as an accessible method in the superinterface, the same semantic rules as class overriding apply. Several methods of superinterface can be overridden by a single method in a subinterface.

如果子接口中定义的方法与超接口中可访问的方法同名，适用与类重写相同的语义规则。超接口的多个方法可以被子接口中的单个方法重写。

```typescript
interface Base {
  m(p: string): void
  m(p: number): void
}
interface Derived extends Base {
  m(p: object): void // m overrides both Base.m(string) and Base.m(number)
}

interface Base2 {
  method_1()
  method_2(p: number)
  method_3(): string
  method_4(a: Array<string>)
  private foo() {} // private method with implementation body
}
interface Derived2 extends Base2 {
  method_1() // overriding
  method_2(p: string) // overloading
  method_3(): number // Compile-time error, return type mismatch
  method_4(a: Array<number>) // Compile-time error, not override-compatible
  foo(p: number): void // new method declaration, Base.foo() not accessible
}
```

### 15.9.3 Override-Compatible Signatures (重写兼容签名)

For class `Derived` (subclass of `Base`), signature `S2` in `Derived` is override-compatible with signature `S1` in `Base` only if all of the following conditions are met:

对于类 `Derived`（`Base` 的子类），`Derived` 中的签名 `S2` 与 `Base` 中的签名 `S1` 重写兼容，仅当满足以下所有条件：

1. Number of parameters is the same (`n = m`).
2. Each parameter type `Ti` is a supertype of `Ui` (contravariance).
3. If return type is `this`, it must be compatible.
4. If return type is not `this`, it must be a subtype (covariance).
5. Number of type parameters is the same (`k = j`).
6. Type parameter constraints are contravariant.

1. 参数数量相同（`n = m`）。
2. 每个参数类型 `Ti` 是 `Ui` 的超类型（逆变）。
3. 如果返回类型是 `this`，则必须兼容。
4. 如果返回类型不是 `this`，则必须是子类型（协变）。
5. 类型参数数量相同（`k = j`）。
6. 类型参数约束满足逆变关系。

```typescript
class Base {}
class Derived extends Base {}
class A1<CovariantTypeParameter extends Base> {}
class B1<CovariantTypeParameter extends Derived> extends A1<CovariantTypeParameter> {}
// OK

class A2<ContravariantTypeParameter extends Derived> {}
class B2<ContravariantTypeParameter extends Base> extends A2<ContravariantTypeParameter> {}
// Compile-time error
```

Examples of override compatibility:

重写兼容性的示例：

```typescript
// 1. Class/Interface Types (类/接口类型)
interface Base3 {
  param(p: Derived): void
  ret(): Base3
}
interface Derived4 extends Base3 {
  param(p: Base3): void // Contravariant parameter
  ret(): Derived4 // Covariant return type
}

// 2. Function Types (函数类型)
interface Base5 {
  param(p: (q: Base5)=>Derived4): void
  ret(): (q: Derived4)=> Base5
}
interface Derived6 extends Base5 {
  param(p: (q: Derived4)=>Base5): void
  ret(): (q: Base5)=> Derived6
}

// 3. Override compatibility with Object (与 Object 的重写兼容性)
interface Base7 {
  kinds_of_return_type(): Object
}
interface Derived8 extends Base7 {
  kinds_of_return_type(): Base7 // Valid overriding
}
```

---

## 15.10 Overloading (重载)

Overloading is the language feature that allows using the same name to call several functions, methods, or constructors with different signatures. The actual entity to be called is determined at compile time. Thus, overloading is compile-time polymorphism by name.

重载是允许使用相同名称调用具有不同签名的多个函数、方法或构造函数的语言特性。实际调用的实体在编译时确定。因此，重载是按名称的编译时多态。

ArkTS supports implicit overloading (determined by names) and explicit overloading (see Explicit Overload Declarations). Overload resolution uses the first-match algorithm.

ArkTS 支持隐式重载（由名称确定）和显式重载（参见显式重载声明）。重载决议使用首次匹配算法。

Overloading for the module scope name `main` is prohibited:

禁止对模块作用域名 `main` 进行重载：

```typescript
function main() {}
function main(p: string[]) {} // Compile-time error
```

### 15.10.1 Implicit Function Overloading (隐式函数重载)

Two or more functions declared with the same name in the same declaration scope are implicitly overloaded.

在同一声明作用域中声明的两个或多个同名函数被隐式重载。

```typescript
function foo(p: number) {} // #1
function foo(p: string) {} // #2

foo(5)    // function #1 is called
foo("5")  // function #2 is called
```

If signatures of two implicitly overloaded non-generic functions are overload-equivalent, then a compile-time error occurs. An implicit overload with instantiation of a generic and overload-equivalent non-generic function causes no compile-time error:

如果两个隐式重载的非泛型函数签名是重载等价的，则发生编译时错误。泛型函数实例化与重载等价的非泛型函数不会导致编译时错误：

```typescript
function foo<T>(x: T) {}
function foo(x: number) {}

foo(1) // OK, instance of foo<T>() with T=number called

function bar(x: number) {}
function bar<T>(x: T) {}

bar(1) // OK, plain bar() called
```

### 15.10.2 Implicit Method Overloading (隐式方法重载)

Two or more methods within a class or an interface are implicitly overloaded if all have the same name and all are either static or non-static.

类或接口中的两个或多个方法在以下条件下被隐式重载：都具有相同的名称，且都是静态的或都是非静态的。

```typescript
class C{
  foo(p: number) {} // #1
  foo(p: string) {} // #2
}

let c = new C()
c.foo(5)    // method #1 is called
c.foo("5")  // method #2 is called
```

If an instantiation of a generic class leads to overload-equivalent methods, the textually first method is called:

如果泛型类的实例化导致重载等价的方法，则调用文本顺序上的第一个方法：

```typescript
class Template<T> {
  foo(p: T) { console.log("generic foo") }
  foo(p: number) { console.log("plain foo") }
  bar(p: number) { console.log("plain bar") }
  bar(p: T) { console.log("generic bar") }
}

let instantiation: Template<number> = new Template<number>
instantiation.foo(1) // prints generic foo
instantiation.bar(1) // prints plain bar
```

### 15.10.3 Implicit Constructor Overloading (隐式构造函数重载)

Two or more unnamed constructors within a class are implicitly overloaded.

类中的两个或多个未命名构造函数被隐式重载。

```typescript
class BigFloat {
  constructor(n: number) { /*body1*/ } // #1
  constructor(s: string) { /*body2*/ } // #2
}

new BigFloat(1)     // constructor #1 is used
new BigFloat("3.14") // constructor #2 is used
```

### 15.10.4 Overload-Equivalent Signatures (重载等价签名)

Signatures `S1` and `S2` are overload-equivalent if both have the same number of parameters and effective signature types of each parameter type are equal. Return types do not affect overload equivalence.

签名 `S1` 和 `S2` 是重载等价的，如果两者具有相同的参数数量且每个参数类型的有效签名类型相同。返回类型不影响重载等价性。

```typescript
function foo(x: Array<string>): string {}
function foo(x: Array<number>): number {} // Compile-time error
```

---

## 15.11 Overload Resolution (重载决议)

Overload resolution selects one entity to call from an ordered overload set. The process takes overloaded entities one after another from an overload set, and checks the call of each entity to be valid. The first entity for which the call is valid is the selected entity.

重载决议从有序重载集中选择一个实体进行调用。该过程依次检查每个重载实体的调用是否有效。第一个调用有效的实体即为被选中的实体。

A call of an entity is valid if each required parameter has an argument, there is no excess argument, and each argument is assignable to a corresponding parameter type.

实体的调用在以下条件下有效：每个必需参数都有对应参数，没有多余参数，且每个参数可赋值给对应的参数类型。

### 15.11.1 Forming an Overload Set (形成重载集)

Only a single overload set is created for each overloaded name in a scope. The order is determined as follows:

每个作用域中的每个重载名称只创建一个重载集。顺序按如下方式确定：

1. Implicit only: textual order of declaration (仅隐式：声明的文本顺序)；
2. Explicit only: order of entities listed (仅显式：列出的实体顺序)；
3. Combination: explicit overload has higher priority (组合：显式重载具有更高优先级)。

### 15.11.2 Overload Set for Functions (函数的重载集)

```typescript
function fooN(n: number) {}
function foo() {} // foo#1
function foo(b: boolean) {} // foo#2
function fooX(x?: number) {}

overload foo {fooN, foo, fooX}
// The overload set for foo is {fooN, foo#1, foo#2, fooX}

foo(1)     // fooN is called
foo()      // foo#1 is called
foo(true)  // foo#2 is called
```

### 15.11.3 Overload Set for Interface Methods (接口方法的重载集)

Formed from implicitly/explicitly overloaded methods and overload sets from superinterfaces. Methods already added are not added again.

由隐式/显式重载方法和超接口的重载集形成。已添加的方法不再重复添加。

```typescript
interface I1 {
  foo(x: number) // #1
}
interface I2 {
  foo(s: string) // #2
  foo(b: boolean) // #3
}
interface J extends I1, I2 {
  foo() // #4
  /* The overload set is {foo#4, foo#1, foo#2, foo#3} */
}
```

### 15.11.4 Overload Set for Class Static Methods (类静态方法的重载集)

```typescript
class C {
  static foo() {} // foo#1
  static foo(b: boolean) {} // foo#2
  static fooX(x?: number) {}
  static overload foo {foo, fooX}
  // The overload set is {foo#1, foo#2, fooX}
}
C.foo(1)     // fooX is called
C.foo()      // foo#1 is called
C.foo(true)  // foo#2 is called
```

### 15.11.5 Overload Set for Class Instance Methods (类实例方法的重载集)

Formed from methods defined in the class, then direct superclass methods, then superinterface methods. Only direct supertypes are considered.

由类中定义的方法、直接超类方法和超接口方法形成。只考虑直接超类型。

```typescript
interface I { foo(x: number) /* #1 */ }
class C { foo(s: string) {} /* #2 */ }
class D extends C implements I {
  foo(x: number) {} // overrides #1
  foo(x: boolean) {} // #3
  /* The overload set is {foo#1, foo#3, foo#2} */
}
```

### 15.11.6 Overload Set for Constructors (构造函数的重载集)

```typescript
class C {
  constructor() {} // ctor#1
  constructor(s: string) // ctor#2
  constructor fromNumber(n: number) {}
  overload constructor { fromNumber }
}
/* The overload set is {ctor#1, ctor#2, fromNumber} */

new C()     // ctor#1 is used
new C("aa") // ctor#2 is used
new C(1)    // fromNumber is used
```

### 15.11.7 Overload Set Warning (重载集警告)

A compile-time warning is issued if the order of entities in an overload set implies that some overloaded entity can never be selected.

如果重载集中实体的顺序意味着某个重载实体永远不会被选中，则发出编译时警告。

```typescript
overload foo {f1, f2, f3} // warning: f3 will never be called
```

### 15.11.8 Overload Set at Method Call (方法调用处的重载集)

An identifier at the call site can denote both instance methods and Functions with Receiver. If both are present, the overload set for methods is used.

调用处的标识符可以同时表示实例方法和带接收器的函数。如果两者都存在，则使用方法的重载集。

```typescript
class C {}
function foo(this: C) {} // #1
function foo(this: C, s: string) {} // #2
function foo(c: C, n: number) {} // #3

let c = new C()
c.foo() // only #1, #2 are considered (functions with receiver)
foo(c)  // all three functions are considered
```

### 15.11.9 Overloading and Overriding (重载与重写)

When calling an overloaded method, both overloading and overriding influence the actual method. Overload resolution selects at compile time, but the method can be overridden in subtypes.

调用重载方法时，重载和重写都会影响实际方法。重载决议在编译时选择，但方法可以在子类型中被重写。

```typescript
class C1 {}
class C2 extends C1 {}

class A {
  foo(c: C2) { console.log("A.C2") }
  foo(c: C1) { console.log("A.C1") }
}

class B extends A {
  override foo(c: C2) { console.log("B.C2") }
}

let a: A = new B()
a.foo(new C2()) // output: B.C2 (overridden in B)
a.foo(new C1()) // output: A.C1 (not overridden)
```

### 15.11.10 Dynamic Resolution of Method Calls (方法调用的动态决议)

The actual method to be invoked is determined at runtime based on the statically resolved method and the actual type of `objectReference`. For instance method calls, the resolution searches through the type hierarchy. If resolution fails, a runtime error occurs.

实际调用的方法在运行时根据静态解析方法和 `objectReference` 的实际类型确定。对于实例方法调用，决议搜索类型层次结构。如果决议失败，则发生运行时错误。

---

## 15.12 Type Erasure (类型擦除)

Type erasure refers to special handling of some language types (primarily Generics) as members of a smaller subset of the type system. The subset defined via type mapping is called effective type.

类型擦除指将某些语言类型（主要是泛型）作为类型系统较小子集的成员进行特殊处理。通过类型映射定义的子集称为有效类型。

Effective type mapping properties (有效类型映射属性):

- If `A` is a subtype of `B`, then `EffectiveType(A)` is a subtype of `EffectiveType(B)`.
- `EffectiveType(A | B)` is identical to `EffectiveType(A) | EffectiveType(B)`.
- `A | undefined` is a subtype of `EffectiveType(A | undefined)`.

Type mapping determines effective types:

类型映射确定有效类型：

| Original Type (原始类型) | Effective Type (有效类型) |
|---|---|
| `Any` | `Any` |
| `never` | `never` (as return type) or `undefined` otherwise |
| `undefined` or `void` | `undefined` |
| `null` | `null` |
| Generic types | Instantiation with variance-based type arguments (基于型变的类型参数实例化) |
| Type Parameters | Type parameter constraint (类型参数约束) |
| Union types | Union of effective types of constituents (组成类型有效类型的联合) |
| Array types `T[]` | Same as `Array<T>` |
| Fixed-Size Array | `FixedArray<T>` (preserved, 保留) |
| Function types | Internal generic function type with `Any` params, `never` return |
| Tuple types | Internal generic tuple type |
| String Literal Types | `string` |
| `Awaited<T>` | Varies based on `T` |
| `NonNullish<T>` | `EffectiveType(T) - null` |
| `Partial<T>` | Special runtime partial class |
| `Required<T>` | `EffectiveType(T)` |
| `Readonly<T>` | `EffectiveType(T)` |
| `Record<K, V>` | `Map<EffectiveType(K), EffectiveType(V)>` |
| `ReturnType<F>` | `EffectiveType(return type of F)` |

```typescript
class A<T> {
  field: T
  constructor(value: T) { this.field = value }
}

function unsafe(p: Object): A<number> {
  return p as A<number> // OK, but check is against A<>, not A<number>
}

let a: A<number> = unsafe(new A<string>("a"))
let n = a.field // Exception: expected number but actual type is string
```

---

## 15.13 Static Initialization (静态初始化)

Static initialization is a routine performed once for each class, namespace, or module. It presumes executing initializers of variables or static fields, top-level statements, and code inside static blocks.

静态初始化是对每个类、命名空间或模块执行一次的例程。包括执行变量或静态字段的初始化器、顶层语句和静态块内的代码。

Static initialization is performed before calling a static method, accessing a static field, creating a new class instance, or calling a function/accessing a variable of a namespace or module.

静态初始化在调用静态方法、访问静态字段、创建新类实例或调用命名空间/模块的函数/变量之前执行。

> **Note (注意):** None of the operations above invokes a static initialization of the same entity recursively if it is not completed. If static initialization routines of two concurrently initialized classes are circularly dependent, then a deadlock can occur.

> **注意：** 上述操作都不会在未完成时递归调用同一实体的静态初始化。如果两个并发初始化的类的静态初始化例程循环依赖，则可能发生死锁。

### 15.13.1 Static Initialization Safety (静态初始化安全性)

A compile-time error occurs if a named reference refers to a not yet initialized entity (variable or static field). If detecting this is not possible at compile time, runtime evaluation produces default value or throws `NullPointerError`.

如果命名引用引用了尚未初始化的实体（变量或静态字段），则发生编译时错误。如果无法在编译时检测，运行时求值产生默认值或抛出 `NullPointerError`。

---

## 15.14 Compatibility Features (兼容性特性)

Some features are added to ArkTS for smooth TypeScript compatibility. Using these features in ArkTS programming is not recommended in most cases.

ArkTS 中添加了一些特性以支持平滑的 TypeScript 兼容性。在大多数情况下，不建议在 ArkTS 编程中使用这些特性。

### 15.14.1 Extended Conditional Expressions (扩展条件表达式)

ArkTS provides extended semantics for conditional expressions based on the concept of truthiness that extends boolean logic to operands of non-boolean types.

ArkTS 基于真值性概念为条件表达式提供了扩展语义，将布尔逻辑扩展到非布尔类型的操作数。

> **Note (注意):** The extended semantics is to be deprecated in one of the future versions of ArkTS.

> **注意：** 扩展语义将在 ArkTS 的未来版本中被弃用。

| Value Type Kind (值类型种类) | When false (何时为 false) | When true (何时为 true) |
|---|---|---|
| string (字符串) | empty string (空字符串) | non-empty string (非空字符串) |
| boolean (布尔) | `false` | `true` |
| char (字符) | `'\u0000'` | any other value |
| number (double/float) | `0` or `NaN` | any other number |
| any integer type (整数类型) | `== 0` | `!= 0` |
| bigint | `== 0n` | `!= 0n` |
| null or undefined | always (始终) | never (从不) |
| Union types (联合类型) | per constituent rules | per constituent rules |
| Other non-Nullish types | never (从不) | always (始终) |

Extended semantics of `&&` and `||` affects the resultant type:

`&&` 和 `||` 的扩展语义影响结果类型：

- For `A && B`: If `A` is known, type is `B` when `A` is true, else `A`. If unknown, type is `A | B`.
- For `A || B`: If `A` is known, type is `B` when `A` is false, else `A`. If unknown, type is `A | B`.

```typescript
console.log(typeof (false || 1)) // int
console.log(typeof (true || 1))  // boolean
for (let i = 10; i; i--) {
  console.log(i)
}
// Output: 10, 9, 8, 7, 6, 5, 4, 3, 2, 1
```

# Chapter 6. Contexts and Conversions / 第6章 上下文与转换

---

Contexts can be of the following kinds:

上下文可以分为以下几类：

- Assignment-like Contexts;
- String Operator Contexts with string concatenation (operator '+');
- Numeric Operator Contexts with all numeric operators ('+', '-', etc.).

- 赋值类上下文（Assignment-like Contexts）；
- 使用字符串拼接（运算符 '+'）的字符串运算符上下文（String Operator Contexts）；
- 使用所有数值运算符（'+'、'-' 等）的数值运算符上下文（Numeric Operator Contexts）。

---

## 6.1 Assignment-like Contexts / 赋值类上下文

Assignment-like contexts include the following:

赋值类上下文包括以下几种：

- Declaration contexts that allow setting an initial value to a variable (see Variable Declarations), a constant (see Constant Declarations), or a field (see Field Declarations) with an explicit type annotation;

- 声明上下文，允许为带有显式类型注解的变量（参见变量声明）、常量（参见常量声明）或字段（参见字段声明）设置初始值；

- Assignment contexts that allow assigning (see Assignment) an expression value to a variable;

- 赋值上下文，允许将表达式值赋（参见赋值）给变量；

- Call contexts that allow assigning an argument value to a corresponding formal parameter of a function, method, constructor or lambda call (see Function Call Expression, Method Call Expression, Explicit Constructor Call, and New Expressions);

- 调用上下文，允许将参数值赋给函数、方法、构造函数或 lambda 调用的相应形参（参见函数调用表达式、方法调用表达式、显式构造函数调用和 new 表达式）；

- Return contexts (see return Statements) that allow specifying a resultant value of a function, method or lambda call;

- 返回上下文（参见 return 语句），允许指定函数、方法或 lambda 调用的返回值；

- Composite literal contexts that allow setting an expression value to an array element (see Array Literal Type Inference from Context), a class, or an interface field (see Object Literal).

- 复合字面量上下文，允许将表达式值设置给数组元素（参见从上下文推断数组字面量类型）、类或接口字段（参见对象字面量）。

The examples are presented below:

示例如下：

```typescript
// declaration contexts:
let x: number = 1
const str: string = "done"
class C {
    f: string = "aa"
}

// assignment contexts:
x = str.length
new C().f = "bb"
```

```typescript
// call contexts:
function foo<T1, T2>(p1: T1, p2: T2) {
    let t1: T1 = p1
    let t2: T2 = p2
}

function foo(s: string) {}
foo("hello")

// composite literal contexts:
let a: number[] = [str.length, 11]
```

In all these cases, the expression type must be assignable to the target type (see Assignability). Assignability allows using of one of Implicit Conversions. If there is no applicable conversion, then a compile-time error occurs.

在所有这些情况下，表达式类型必须可赋值给目标类型（参见可赋值性）。可赋值性允许使用隐式转换之一。如果没有适用的转换，则会发生编译时错误。

---

## 6.2 String Operator Contexts / 字符串运算符上下文

String context applies only to a non-string operand of the binary operator '+' if the other operand is string.

字符串上下文仅在二元运算符 '+' 的另一个操作数为 string 时，适用于非 string 操作数。

String conversion for a non-string operand is evaluated as follows:

非 string 操作数的字符串转换规则如下：

- An operand of an integer type (see Integer Types and Operations) is converted to type string with a value that represents the operand in the decimal form.

- 整数类型（参见整数类型与操作）的操作数转换为 string 类型，其值以十进制形式表示该操作数。

- An operand of a floating-point type (see Floating-Point Types and Operations) is converted to type string with a value that represents the operand in the decimal form without the loss of information.

- 浮点类型（参见浮点类型与操作）的操作数转换为 string 类型，其值以十进制形式表示该操作数，不丢失信息。

- An operand of type boolean is converted to type string with the values true or false.

- boolean 类型的操作数转换为 string 类型，值为 "true" 或 "false"。

- An operand of enumeration type (see Enumerations) is converted to type string with the value of the corresponding enumeration member if values of enumeration are of type string.

- 枚举类型（参见枚举）的操作数，当枚举值为 string 类型时，转换为 string 类型，值为相应枚举成员的值。

- The operand of a nullish type that has a nullish value is converted as follows:
  - Operand null is converted to string "null".
  - Operand undefined is converted to string "undefined".

- 具有空值的空类型（nullish type）操作数按以下方式转换：
  - null 操作数转换为字符串 "null"。
  - undefined 操作数转换为字符串 "undefined"。

- An operand of a reference type or an enum type with non-string values is converted by applying the method call toString().

- 引用类型或具有非 string 值的枚举类型的操作数，通过调用 toString() 方法进行转换。

If there is no applicable conversion, then a compile-time error occurs. The target type in this context is always string:

如果没有适用的转换，则会发生编译时错误。此上下文中的目标类型始终为 string：

```typescript
console.log("" + null)            // prints "null"
console.log("value is " + 123)    // prints "value is 123"
console.log("BigInt is " + 123n)  // prints "BigInt is 123"
console.log(15 + " steps")        // prints "15 steps"
let x: string | null | undefined = null
console.log("string is " + x)     // prints "string is null"
x = undefined
console.log("string is " + x)     // prints "string is undefined"
```

---

## 6.3 Numeric Operator Contexts / 数值运算符上下文

Numeric contexts apply to the operands of an arithmetic operator. Numeric contexts use numeric types conversions (see Widening Numeric Conversions), and ensure that each argument expression can be converted to target type T while the arithmetic operation for the values of type T is being defined.

数值上下文适用于算术运算符的操作数。数值上下文使用数值类型转换（参见宽化数值转换），并确保每个参数表达式都可以转换为目标类型 T，同时对类型 T 的值定义算术运算。

An operand of enumeration type (see Enumerations) can be used in a numeric context if enumeration base type is a numeric type. The type of this operand is assumed to be the same as the enumeration base type.

如果枚举基类型为数值类型，枚举类型（参见枚举）的操作数可以在数值上下文中使用。此操作数的类型被视为与枚举基类型相同。

Numeric contexts take the following forms:

数值上下文采用以下形式：

- Unary Expressions;
- Exponentiation Expression;
- Multiplicative Expressions;
- Additive Expressions;
- Shift Expressions;
- Relational Expressions;
- Equality Expressions;
- Bitwise and Logical Expressions;
- Conditional-And Expression;
- Conditional-Or Expression.

- 一元表达式；
- 幂运算表达式；
- 乘法表达式；
- 加法表达式；
- 移位表达式；
- 关系表达式；
- 相等表达式；
- 按位和逻辑表达式；
- 条件与表达式；
- 条件或表达式。

### 6.3.1 Numeric Conversions for Relational and Equality Operands / 关系和相等操作数的数值转换

Relational and equality operators (see Relational Expressions and Equality Expressions) allow implicit conversion of numeric type operands of different sizes (see Widening Numeric Conversions). Specific details of such conversions are discussed in Specifics of Numeric Operator Contexts. The situation for the relational operator '<' is represented in the example below:

关系和相等运算符（参见关系表达式和相等表达式）允许对不同大小的数值类型操作数进行隐式转换（参见宽化数值转换）。此类转换的具体细节在数值运算符上下文的具体规则中讨论。关系运算符 '<' 的情况如下例所示：

```typescript
let a: int = 1
let b: long = 0

if (b < a) {
    // 'a' converted to 'long' prior to comparison
    ;
}
```

### 6.3.2 char Conversions for Relational and Equality Operands / 关系和相等操作数的 char 转换

Relational and equality operators (see Relational Expressions and Equality Expressions) allow implicit conversion of type char operand if other operand is of a numeric type. A char type operand is widened to one of the following:

关系和相等运算符（参见关系表达式和相等表达式）允许在另一个操作数为数值类型时，对 char 类型操作数进行隐式转换。char 类型操作数宽化为以下之一：

- Type int if the other operand is of types byte, char or int; or
- Type of the other operand.

- 如果另一个操作数是 byte、char 或 int 类型，则宽化为 int 类型；或
- 宽化为另一个操作数的类型。

The situation for the relational operator '<' is represented in the example below:

关系运算符 '<' 的情况如下例所示：

```typescript
function foo(c: char, b: byte, i: int, l: long, d: double) {
    c < b  // 'c' and 'b' are converted to 'int' prior to comparison
    c < i  // 'c' is converted to 'int' prior to comparison
    c < l  // 'c' is converted to 'long' prior to comparison
    c < d  // 'c' is converted to 'double' prior to comparison
}
```

---

## 6.4 Implicit Conversions / 隐式转换

This section describes all implicit conversions that are allowed. Each conversion is allowed in a particular context (e.g., if an expression that initializes a local variable is subject to Assignment-like Contexts, then the rules of this context define what specific conversion is implicitly chosen for the expression).

本节描述所有允许的隐式转换。每种转换仅在特定上下文中被允许（例如，如果初始化局部变量的表达式受赋值类上下文约束，则该上下文的规则决定为该表达式隐式选择哪种具体转换）。

### 6.4.1 Widening Numeric Conversions / 宽化数值转换

Widening numeric conversion converts a value of a numeric type (see Numeric Types) to one of the following:

宽化数值转换将数值类型（参见数值类型）的值转换为以下之一：

- Larger numeric type; or
- Union type (see Widening Numeric to a Union Type).

- 更大的数值类型；或
- 联合类型（参见宽化数值到联合类型）。

This conversion never causes a runtime error.

此转换永远不会导致运行时错误。

```typescript
function foo(l: long) {}
function bar(d: double) {}

let b: byte = 1
let s: short = 2
let i: int = 3

foo(b)  // byte to long conversion
foo(s)  // short to long conversion
foo(i)  // int to long conversion

let f: float = 3.14f

bar(i)  // int to double conversion
bar(f)  // float to double conversion
```

All widening numeric conversions are presented in the following table:

所有宽化数值转换如下表所示：

| From Type / 源类型 | To Type / 目标类型 |
|--------------------|-------------------|
| `byte` | `short`, `int`, `long`, `float`, `double` |
| `short` | `int`, `long`, `float`, `double` |
| `int` | `long`, `float`, or `double` |
| `long` | `float` or `double` |
| `float` | `double` |

The above conversions cause no loss of information about the overall magnitude of a numeric value. Some least significant bits of the value can be lost only in conversions from an integer type to a floating-point type if the IEEE 754 round-to-nearest mode is used correctly. The resultant floating-point value is properly rounded to the integer value.

上述转换不会丢失数值总体大小的信息。只有在从整数类型转换为浮点类型时，如果正确使用了 IEEE 754 舍入到最近模式，可能会丢失一些最低有效位。结果的浮点值会被正确地舍入为整数值。

### 6.4.2 Widening Numeric to a Union Type / 宽化数值到联合类型

A numeric value v is converted to Ui of union type (U1 | ... | Un), if Ui is a single numeric type in the union that is larger than the value type. Otherwise, a compile-time error occurs.

数值 v 被转换为联合类型 (U1 | ... | Un) 的 Ui，前提是 Ui 是联合类型中比值类型更大的单一数值类型。否则，发生编译时错误。

> **[EN]** Note: Before widening to a union type, the following semantic rules are applied in most cases:
> - Type Inference for Constant Expressions if v is a numeric literal; or
> - Subtyping for Union Types if Ui is equal to the value type.
> If one of these rules applies successfully, then no widening conversion is required.

> **[CN]** 注意：在宽化到联合类型之前，大多数情况下会应用以下语义规则：
> - 如果 v 是数值字面量，则应用常量表达式的类型推断；或
> - 如果 Ui 等于值类型，则应用联合类型的子类型关系。
> 如果其中一条规则成功应用，则不需要宽化转换。

All cases are represented in the following example:

所有情况如下例所示：

```typescript
let s: short = 1
let i: int = 2

let u: byte | int = 256  // OK, type inference for numeric literal
console.log(u instanceof int)  // output: true

u = i  // OK, subtyping
console.log(u instanceof int)  // output: true

u = s  // OK, widening to union type, short => int conversion
console.log(u instanceof int)  // output: true
```

### 6.4.3 Enumeration to Numeric Type Conversion / 枚举到数值类型的转换

If enumeration base type is a numeric type, then a value of the enumeration type is converted to one of the following:

如果枚举基类型是数值类型，则枚举类型的值被转换为以下之一：

- Numeric type equal to or larger than the enumeration base type; or
- Union type considering the enumeration base type (see Widening Numeric to a Union Type).

- 等于或大于枚举基类型的数值类型；或
- 考虑枚举基类型的联合类型（参见宽化数值到联合类型）。

This conversion never causes a runtime error.

此转换永远不会导致运行时错误。

```typescript
enum IntegerEnum {a, b, c}
let int_enum: IntegerEnum = IntegerEnum.b
let int_value: int = int_enum  // int_value will get the value 1
let number_value: number = int_enum
/*
number_value will get the value 1 as a result of conversion
to a larger numeric type
*/

enum DoubleEnum: double {a = 1.0, b = 2.0, c = 3.141592653589}
let d_enum: DoubleEnum = DoubleEnum.a
let d_value: double = d_enum  // d_value will get the value 1.0
```

### 6.4.4 Enumeration to string Type Conversion / 枚举到 string 类型的转换

A value of enumeration with string base type is converted to type string or to a union type (see Union Types) that contains type string. This conversion never causes a runtime error.

基类型为 string 的枚举值被转换为 string 类型，或转换为包含 string 类型的联合类型（参见联合类型）。此转换永远不会导致运行时错误。

```typescript
enum StringEnum {a = "a", b = "b", c = "c"}
let s_enum: StringEnum = StringEnum.a
let s: string = s_enum  // 's' will get the value of "a"

let u: string | number = s_enum  // 'u' will get the value of "a"
```

---

## 6.5 Numeric Casting Conversions / 数值强制转换

A numeric casting conversion occurs if the target type and the expression type are both numeric. The context for a numeric casting conversion is where conversion methods are used as defined in the standard library (see Standard Library). The explicit use of methods for numeric cast conversions is represented in the following example:

当目标类型和表达式类型都是数值类型时，发生数值强制转换。数值强制转换的上下文是使用标准库（参见标准库）中定义的转换方法的位置。数值强制转换方法的显式使用如下例所示：

```typescript
function process_int(an_int: int) {
    /* ... */
}

let pi = 3.14
process_int(pi.toInt())
```

A numeric casting conversion never causes a runtime error.

数值强制转换永远不会导致运行时错误。

Numeric casting conversion of an operand of type double to target type float is performed in compliance with the IEEE 754 rounding rules. This conversion can lose precision or range, resulting in the following:

double 类型的操作数到目标类型 float 的数值强制转换按照 IEEE 754 舍入规则执行。此转换可能丢失精度或范围，导致以下结果：

- Float zero from a nonzero double; and
- Float infinity from a finite double.

- 从非零 double 得到浮点零；以及
- 从有限 double 得到浮点无穷大。

Double NaN is converted to Float NaN. Double infinity is converted to the same-signed floating-point infinity.

double NaN 被转换为 float NaN。double 无穷大被转换为同号的浮点无穷大。

A numeric conversion of a floating-point type operand to target types long or int is performed by the following rules:

浮点类型操作数到目标类型 long 或 int 的数值转换按以下规则执行：

- If the operand is NaN, then the result is 0 (zero).

- 如果操作数是 NaN，则结果为 0（零）。

- If the operand is positive infinity, or if the operand is too large for the target type, then the result is the largest representable value of the target type.

- 如果操作数是正无穷大，或操作数对目标类型而言太大，则结果是目标类型的最大可表示值。

- If the operand is negative infinity, or if the operand is too small for the target type, then the result is the smallest representable value of the target type.

- 如果操作数是负无穷大，或操作数对目标类型而言太小，则结果是目标类型的最小可表示值。

- Otherwise, the result is the value that rounds toward zero by using IEEE 754 round-toward-zero mode.

- 否则，结果为使用 IEEE 754 向零舍入模式向零舍入后的值。

A numeric casting conversion of a floating-point type operand to types byte or short is performed in two steps as follows:

浮点类型操作数到 byte 或 short 类型的数值强制转换分两步执行：

- The casting conversion to int is performed first (see above);
- Then, the int operand is cast to the target type.

- 首先执行到 int 的强制转换（见上文）；
- 然后，将 int 操作数强制转换为目标类型。

A numeric casting conversion from an integer type to a smaller integer type I discards all bits except the N lowest ones, where N is the number of bits used to represent type I. This conversion can lose the information on the magnitude of the numeric value. The sign of the resulting value can differ from that of the original value.

从整数类型到更小整数类型 I 的数值强制转换会丢弃除最低 N 位之外的所有位，其中 N 是用于表示类型 I 的位数。此转换可能丢失数值大小的信息。结果值的符号可能与原始值的符号不同。

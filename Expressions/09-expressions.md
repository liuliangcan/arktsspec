# Chapter 7. Expressions (第7章 表达式)

## 7.1 Operators (运算符)

An expression is a composition of an operator with its operands. Parentheses are used to change the order of calculation.

表达式是由运算符及其操作数组成的复合体。括号用于改变计算顺序。

Operators, or operator signs, are tokens that denote various actions, i.e., addition, subtraction, etc. (see Operators and Punctuators) to be performed on the values of operands.

运算符（或运算符符号）是表示各种操作的标记，即加法、减法等（参见运算符和标点符），用于对操作数的值执行运算。

Depending on the number of operands, operators can be as follows:
- Unary operator has a single operand,
- Binary operator has two operands, and
- Ternary operator has three operands.

根据操作数的数量，运算符可以分为以下几类：
- 一元运算符有一个操作数，
- 二元运算符有两个操作数，
- 三元运算符有三个操作数。

Some operators can be both unary and binary.

某些运算符既可以是一元的也可以是二元的。

Each operator has precedence and associativity which are significant if an expression has several operators:
- Precedence defines operator priority, i.e., the order of evaluation of operators with different precedence.
- Associativity defines the direction of evaluation (left-to-right or right-to-left) if several operators have the same precedence.

每个运算符都有优先级和结合性，当一个表达式有多个运算符时这两者非常重要：
- 优先级定义了运算符的优先次序，即不同优先级的运算符的计算顺序。
- 结合性定义了当多个运算符具有相同优先级时的计算方向（从左到右或从右到左）。

For example, the sum is calculated first due to the higher precedence of '+', and then assignments are processed from right to left due to the right associativity of '=' in the following chunk of code:

例如，在以下代码片段中，由于 '+' 的优先级更高，加法首先被计算，然后由于 '=' 的右结合性，赋值从右到左处理：

```
1 let a: number = 1, b: number
2 b = a = a + 10
3 console.log(b) // prints 11
```

> **Note (注意)** The parentheses '()' are the grouping operator that has the highest precedence and allows changing the order of expression evaluation. The complete list of operators indicating their precedence and associativity is provided in Operator Precedence.

括号 '()' 是具有最高优先级的分组运算符，允许改变表达式的求值顺序。运算符及其优先级和结合性的完整列表在运算符优先级中提供。

### 7.1.1 Operator Precedence (运算符优先级)

The table below summarizes the entire information on the precedence and associativity of operators. Each section on a particular operator also contains detailed information.

下表汇总了运算符的优先级和结合性的全部信息。每个特定运算符的章节也包含详细信息。

| Operator (运算符) | Precedence (优先级) | Associativity (结合性) |
|---|---|---|
| Grouping '()' | | n/a |
| Member access and chaining '.', '?.' | | left-to-right |
| Access and call '[]', '.', '()', new | | n/a |
| Postfix increment and decrement '++', '--' | | n/a |
| Postfix '!' (ensure-not-nullish operator) | | n/a |
| Prefix increment and decrement, unary plus and minus, Prefix '!' (logical NOT), bitwise complement, typeof, await '++', '--', '+', '-', '!', '~', typeof, await | | n/a |
| Exponentiation '**' | | right-to-left |
| Multiplicative '*', '/', '%' | | left-to-right |
| Additive '+', '-' | | left-to-right |
| Cast | as | left-to-right |
| Shift '<<', '>>', '>>>' | | left-to-right |
| Relational '<>', '<=', '>=', instanceof | | left-to-right |
| Equality '==', '!=' | | left-to-right |
| Bitwise AND '&' | | left-to-right |
| Bitwise exclusive OR '^' | | left-to-right |
| Bitwise inclusive OR '|' | | left-to-right |
| Logical AND '&&' | | left-to-right |
| Logical OR '\|\|' | | left-to-right |
| Null-coalescing '??' | | left-to-right |
| Ternary | condition ? whenTrue : whenFalse | right-to-left |
| Assignment '=', '+=', '-=', '%=', '*=', '/=', '&=', '^=', '\|=', '<<=', '>>=', '>>>=' | | right-to-left |

## 7.2 Evaluation of Expressions (表达式的求值)

The result of a program expression evaluation denotes the following:
- Variable (the term variable is used here in the general, non-terminological sense to denote a modifiable lvalue in the left-hand side of an assignment); or
- Value (results found elsewhere).

程序表达式求值的结果表示以下之一：
- 变量（此处"变量"一词是在一般的、非术语意义上使用的，表示赋值左侧的可修改左值）；或
- 值（在其他地方找到的结果）。

A variable or a value are equally considered the value of the expression if such a value is required for further evaluation. The type of an expression is determined at compile time (see Type of Expression).

如果需要某个值进行进一步求值，则变量或值都被视为表达式的值。表达式的类型在编译时确定（参见表达式的类型）。

> **Note (注意)** An expression is a sequence of operators and operands that specifies a computation. The evaluation of an expression can produce side effects. Any expression can be a subexpression of a more complex expression. E.g., the function call in f()*3 is in turn a subexpression of a multiplication expression. Constant expressions (see Constant Expressions) are the expressions with values that can be determined at compile time.

表达式是指定计算的一组运算符和操作数序列。表达式的求值可能产生副作用。任何表达式都可以是更复杂表达式的子表达式。例如，f()*3 中的函数调用又是一个乘法表达式的子表达式。常量表达式（参见常量表达式）是其值可以在编译时确定的表达式。

### 7.2.1 Type of Expression (表达式的类型)

Every expression in the ArkTS programming language has a type. The type of an expression is determined at compile time. In most contexts, an expression must be compatible with the type expected in the context. This type is called the target type. If no target type is available in the context, then the expression is called a standalone expression:

ArkTS编程语言中的每个表达式都有一个类型。表达式的类型在编译时确定。在大多数上下文中，表达式必须与上下文中期望的类型兼容。这种类型称为目标类型。如果上下文中没有可用的目标类型，则该表达式称为独立表达式：

```
1 let a = expr0 // no target type is available
2
3 function foo() {
4   expr0 // no target type is available
5 }
```

Otherwise, the expression is non-standalone:

否则，该表达式是非独立的：

```
1 let a: number = expr1 // target type of expr1 is number
2
3 function foo(s: string) {}
4 foo(expr2) // target type of expr2 is string
```

In some cases, the type of an expression cannot be inferred (see Type Inference) from the expression itself (see Object Literal as an example). If such an expression is used as a standalone expression, then a compile-time error occurs:

在某些情况下，表达式的类型无法从表达式本身推断（参见类型推断）（以对象字面量为例）。如果这样的表达式作为独立表达式使用，则会发生编译时错误：

```
1 class P { x: number, y: number }
2
3 let x = {x: 10, y: 10} // standalone object literal - compile time error
4 let y: P = {x: 10, y: 10} // OK, type of object literal is inferred
```

The evaluation of an expression type requires completing the following steps:

表达式类型的求值需要完成以下步骤：

1. Collect information for type inference (type annotation, generic constraints, etc);
   收集类型推断的信息（类型注解、泛型约束等）；
2. Perform Type Inference;
   执行类型推断；
3. If the expression type is not yet inferred at a previous step, and the expression is a literal in the general sense, including Array Literal, then an attempt is made to evaluate the type from the expression itself.
   如果表达式类型在前面的步骤中尚未推断出来，且表达式是广义上的字面量（包括数组字面量），则尝试从表达式本身推断类型。

A compile-time error occurs if none of these steps produces an appropriate expression type.

如果这些步骤都没有产生合适的表达式类型，则会发生编译时错误。

If the expression type is readonly, then the target type must also be readonly. Otherwise, a compile-time error occurs:

如果表达式类型是 readonly 的，则目标类型也必须是 readonly 的。否则，会发生编译时错误：

```
 1 let readonly_array: readonly number[] = [1, 2, 3]
 2
 3 foo1(readonly_array) // OK
 4 foo2(readonly_array) // Compile-time error
 5
 6 function foo1(p: readonly number[]) {}
 7 function foo2(p: number[]) {}
 8
 9 let writable_array: number[] = [1, 2, 3]
10 foo1(writable_array) // OK, as always safe
```

### 7.2.2 Normal and Abrupt Completion of Expression Evaluation (表达式求值的正常和异常完成)

The evaluation of an expression requires several steps of computation. An expression is said to be evaluated normally if all necessary steps of the evaluation complete with no error thrown. If an error thrown at any step stops the evaluation of an expression, then the situation is defined as an abrupt completion. The cause of an abrupt completion is explained in the value attached to the error object.

表达式的求值需要多个计算步骤。如果求值的所有必要步骤都完成且没有抛出错误，则称该表达式正常求值。如果在任何步骤抛出的错误停止了表达式的求值，则该情况被定义为异常完成。异常完成的原因在附加到错误对象的值中进行了解释。

The evaluation of an expression can result in a runtime error as a result of as follows:
- If the value of an array index expression is negative, or greater than, or equal to the length of the array, then an array indexing expression (see Array Indexing Expression) throws RangeError.
- If the type of a value being assigned to a fixed-size array element is not a subtype of an array element type, then an Assignment throws ArrayStoreError.
- If a Cast Expression conversion cannot be performed at runtime, then it throws ClassCastError.
- If a right-hand expression has the zero value, then the integer division or integer remainder (see Division and Remainder) operator throws ArithmeticError.

表达式的求值可能导致运行时错误，原因如下：
- 如果数组索引表达式的值为负数、大于或等于数组的长度，则数组索引表达式抛出 RangeError。
- 如果赋值给固定大小数组元素的值的类型不是数组元素类型的子类型，则赋值抛出 ArrayStoreError。
- 如果强制转换表达式转换在运行时无法执行，则抛出 ClassCastError。
- 如果右侧表达式的值为零，则整数除法或整数取余运算符抛出 ArithmeticError。

An error during the evaluation of an expression can be caused by a possible hard-to-predict and hard-to-handle linkage and virtual machine error.

表达式求值期间的错误可能由难以预测和难以处理的链接和虚拟机错误引起。

Abrupt completion of the evaluation of a subexpression results in the following:
- Immediate abrupt completion of an expression that contains the subexpression (if the evaluation of the contained subexpression is required for the evaluation of the entire expression); and
- Cancellation of all subsequent steps of the normal mode of evaluation.

子表达式求值的异常完成会导致以下结果：
- 包含该子表达式的表达式立即异常完成（如果整个表达式的求值需要该子表达式的求值）；以及
- 取消正常求值模式的所有后续步骤。

The terms complete normally and complete abruptly can also denote normal and abrupt completion of the execution of a statement (see Normal and Abrupt Statement Execution). A statement can complete abruptly for many reasons in addition to an error being thrown.

"正常完成"和"异常完成"这两个术语也可以表示语句执行的正常和异常完成。语句可能因除抛出错误之外的许多原因而异常完成。

### 7.2.3 Order of Expression Evaluation (表达式求值顺序)

Subexpressions of an expression are evaluated from left to right as represented in the examples below:

表达式的子表达式从左到右求值，如下面的示例所示：

- Any right-hand-side expression of a binary operator is evaluated only after the left-hand-side expression is fully evaluated:
  二元运算符的任何右侧表达式只有在左侧表达式完全求值之后才被求值：

```
1 function arg(s: string): int { console.log(s); return 1; }
2
3 arg("left") + arg("right")
4 // Prints:
5 // left
6 // right
```

- The condition of a ternary operator is evaluated first. Then, either the subexpression whenTrue or the subexpression whenFalse is evaluated depending on the condition value:
  三元运算符的条件首先被求值。然后根据条件的值，对 whenTrue 子表达式或 whenFalse 子表达式进行求值：

```
1 function arg(s: string): int { console.log(s); return 1; }
2
3 arg("condition True") ? arg("left 1") : arg("right 1")
4 arg("condition False") * 0 ? arg("left 2") : arg("right 2")
5 // Prints:
6 // condition True
7 // left 1
8 // condition False
9 // right 2
```

- Operands of Conditional-And Expression and Conditional-Or Expression are evaluated from left to right. Depending on the value of the left-hand-side operands, the evaluation of the rightmost operand can be skipped:
  条件与表达式和条件或表达式的操作数从左到右求值。根据左侧操作数的值，可以跳过最右侧操作数的求值：

```
 1 function arg(s: string): int { console.log(s); return 1; }
 2
 3 // Conditional And
 4 arg("left And (true)") && arg("right And")
 5 console.log("---")
 6 arg("left And (false)") * 0 && arg("right And")
 7 console.log("---")
 8
 9 // Conditional Or
10 arg("left Or (true)") && arg("right Or")
11 console.log("---")
12 arg("left Or (false)") * 0 && arg("right Or")
13 console.log("---")
14
15 // Print
16 // left And (true)
17 // right And
18 // ---
19 // left And (false)
20 // ---
21 // left Or (true)
22 // ---
23 // left Or (false)
24 // right Or
```

- Assignment operator behavior requires additional clarification because the operator is right-associative. An expression containing two assignments is represented in the following example:
  赋值运算符的行为需要额外说明，因为该运算符是右结合的。包含两个赋值的表达式如下例所示：

```
 1 class A {
 2   constructor(s: string) { console.log(s); this.tag = s; }
 3   tag: string
 4 }
 5 function f(s: string) { return new A(s); }
 6
 7 console.log(f("left").tag = f("middle").tag = f("right").tag)
 8 // print
 9 // left
10 // middle
11 // right
12 // right
```

The following evaluation steps are performed in the example above:
1. All three subexpressions (left-hand-side, middle, and right-hand-side) are evaluated from left to right. The evaluation of left-hand-side and middle subexpressions results in lhsExpression.
2. After that, two assignments are performed from right to left due to right associativity of the assignment operator. The value of the right-hand-side subexpression is assigned to the middle lhsExpression, and then the result of the middle expression is assigned to the left lhsExpression.

上面的示例中执行了以下求值步骤：
1. 所有三个子表达式（左侧、中间和右侧）从左到右求值。左侧和中间子表达式的求值结果为 lhsExpression。
2. 之后，由于赋值运算符的右结合性，两个赋值从右到左执行。右侧子表达式的值赋给中间的 lhsExpression，然后中间表达式的结果赋给左侧的 lhsExpression。

- The ArkTS programming language follows the order of evaluation as indicated explicitly by parentheses, and implicitly by the precedence of operators. This rule particularly applies for infinity and NaN values of floating-point calculations. ArkTS considers integer addition and multiplication as probably associative. However, floating-point calculations must not be naively reordered because they are unlikely to be computationally associative (even though they appear mathematically associative).

ArkTS编程语言遵循由括号显式指示以及由运算符优先级隐式指示的求值顺序。此规则特别适用于浮点计算的无穷大和 NaN 值。ArkTS 将整数加法和乘法视为可能是可结合的。然而，浮点计算不能被天真地重排序，因为它们不太可能在计算上是可结合的（即使它们在数学上看起来是可结合的）。

### 7.2.4 Evaluation of Arguments (参数的求值)

An evaluation of arguments always progresses from left to right up to the first error, or through the end of the expression; i.e., any argument expression is evaluated after the evaluation of each argument expression to its left completes normally (including comma-separated argument expressions that appear within parentheses in method calls, constructor calls, class instance creation expressions, or function call expressions).

参数的求值始终从左到右进行，直到第一个错误或表达式的末尾；即任何参数表达式在其左侧的每个参数表达式正常完成求值之后才被求值（包括在方法调用、构造函数调用、类实例创建表达式或函数调用表达式中括号内出现的逗号分隔的参数表达式）。

If the left-hand argument expression completes abruptly, then no part of the right-hand argument expression is evaluated.

如果左侧参数表达式异常完成，则右侧参数表达式的任何部分都不会被求值。

```
 1 function arg(s: string): int { console.log(s); return 1; }
 2 function errArg(s: string, v: int): int { console.log(s); return 1 / v }
 3 function test(a: int, b: int, c: int) {}
 4
 5 test(arg("left"), arg("middle"), arg("right"))
 6 test(errArg("errArg (left)", 0), arg("middle"), arg("right"))
 7 // Prints:
 8 // left
 9 // middle
10 // right
11 // errArg (left)
12 // ... divideByZero runtime error reported
```

### 7.2.5 Evaluation of Other Expressions (其他表达式的求值)

These general rules cannot cover the order of evaluation of certain expressions when they from time to time cause exceptional conditions. The order of evaluation of the following expressions requires specific explanation:
- Class instance creation expressions (see New Expressions);
- Resizable Array Creation Expressions;
- Indexing Expressions;
- Method call expressions (see Method Call Expression);
- Assignments involving indexing (see Assignment);
- Lambda Expressions.

这些一般规则无法涵盖某些表达式在偶尔引起异常条件时的求值顺序。以下表达式的求值顺序需要具体说明：
- 类实例创建表达式（参见 new 表达式）；
- 可调整大小数组创建表达式；
- 索引表达式；
- 方法调用表达式（参见方法调用表达式）；
- 涉及索引的赋值（参见赋值）；
- Lambda 表达式。

## 7.3 Literal (字面量)

Literals (see Literals) denote fixed and unchanging values. Type of a literal is the type of an expression. For numeric literals, type of a literal is inferred using Type Inference for Constant Expressions.

字面量（参见字面量）表示固定且不变的值。字面量的类型就是表达式的类型。对于数值字面量，字面量的类型使用常量表达式的类型推断来推断。

## 7.4 Named Reference (命名引用)

An expression can have the form of a named reference as described by the syntax rule as follows:

表达式可以具有命名引用的形式，其语法规则如下所述：

```
namedReference : qualifiedName typeArguments?;
```

Type of a named reference expression is the type of the entity to which a named reference refers.

命名引用表达式的类型是命名引用所引用实体的类型。

QualifiedName (see Names) is an expression that consists of dot-separated names. If qualifiedName consists of a single identifier, then it is called a simple name. Simple name refers to the following:

限定名（参见名称）是由点分隔的名称组成的表达式。如果限定名只包含一个标识符，则称为简单名称。简单名称引用以下内容：

- Entity declared in the current module, i.e.:
  在当前模块中声明的实体，即：
  - Variable name, 变量名，
  - Constant name, 常量名，
  - Function name, 函数名，
  - Accessor name. 访问器名。

- Variable, constant, or parameter declared in a surrounding block, function, method, or lambda body.
  在周围的块、函数、方法或 lambda 体中声明的变量、常量或参数。

If not a simple name, qualifiedName refers to the following:
- Entity imported from a module,
- Entity exported from a namespace,
- Member of some class or interface, or
- Special syntax form of Record Indexing Expression.

如果不是简单名称，限定名引用以下内容：
- 从模块导入的实体，
- 从命名空间导出的实体，
- 某个类或接口的成员，或
- Record 索引表达式的特殊语法形式。

If typeArguments are provided, then qualifiedName is a valid instantiation of the generic method or function. Otherwise, a compile-time error occurs.

如果提供了 typeArguments，则限定名是泛型方法或函数的有效实例化。否则，会发生编译时错误。

A compile-time error also occurs if a name referred by qualifiedName is one of the following:
- Undefined or inaccessible;
- Named constructor (see Named Constructors).

如果限定名所引用的名称是以下之一，也会发生编译时错误：
- 未定义或不可访问的；
- 命名构造函数（参见命名构造函数）。

Type of a named reference is the type of an expression. If a named reference refers to a function name, it is called Function Reference. If a named reference refers to a method name, it is called Method Reference.

命名引用的类型是表达式的类型。如果命名引用引用的是函数名，则称为函数引用。如果命名引用引用的是方法名，则称为方法引用。

### 7.4.1 Function Reference (函数引用)

A function reference refers to a declared or imported function. Type of a function reference is derived from the function signature:

函数引用指的是已声明或已导入的函数。函数引用的类型从函数签名派生：

```
1 function foo(n: number): string { return n.toString() }
2 let func = foo // type of func is (n: number) => string
3 let x = func(1) // foo() called via reference
```

A function reference can refer to a generic function but only if Explicit Generic Instantiations is present, otherwise a compile-time error occurs:

函数引用可以引用泛型函数，但只有在存在显式泛型实例化时才可以，否则会发生编译时错误：

```
1 function gen<T>(x: T) {}
2
3 let a = gen<string> // OK
4 let b = gen // Compile-time error, no explicit type arguments
```

A compile-time error occurs if the name of an overloaded function (see Implicit Function Overloading) or the name of an explicit overload (see Explicit Function Overload) is used as a function reference:

如果重载函数的名称或显式重载的名称被用作函数引用，则会发生编译时错误：

```
 1 function bar(n: number) {}
 2 function bar(s: string) {}
 3
 4 let b = bar // Compile-time error, overloaded function name
 5
 6 function foo1(n: number) {}
 7 function foo2(s: string) {}
 8 overload foo { foo1, foo2 }
 9
10 foo(1) // OK, overload call
11 let x = foo // Compile-time error, explicit overload name
12 let y = foo2 // OK, ref to foo2
```

### 7.4.2 Method Reference (方法引用)

A method reference refers to a static or instance method of a class or an interface. Type of a method reference is derived from the method signature:

方法引用指的是类或接口的静态方法或实例方法。方法引用的类型从方法签名派生：

```
 1 class C {
 2   static foo(n: number) {}
 3   bar(s: string): boolean { return true }
 4 }
 5
 6 // Method reference to a static method
 7 const m1 = C.foo // type of m1 is (n: number) => void
 8
 9 // Method reference to an instance method
10 const m2 = new C().bar // type of m1 is (s: string) => boolean
```

If method reference refers to an instance method, that the named reference is bounded with the used instance of that class or interface.

如果方法引用引用的是实例方法，则命名引用与所使用的类或接口实例绑定。

```
 1 class C {
 2   field = 123
 3   method(): number { return this.field }
 4 }
 5 let c1 = new C
 6 let c2 = new C
 7 let m1 = c1.method // c1 is bounded
 8 let m2 = c2.method // c2 is bounded
 9 c1.field = 42
10 console.log(m1(), m2()) // Outputs: 42 123
```

A method reference can refer to a generic method only if a generic instantiation is explicitly present (see Explicit Generic Instantiations). Otherwise, a compile-time error occurs:

方法引用只有在显式存在泛型实例化时才能引用泛型方法。否则，会发生编译时错误：

```
1 class C {
2   gen<T>(x: T) {}
3 }
4
5 let a = new C().gen<string> // OK
6 let b = new C().gen // Compile-time error, no explicit type arguments
```

A compile-time error occurs if the name of an overloaded method is used as a method reference:

如果重载方法的名称被用作方法引用，则会发生编译时错误：

```
 1 class C {
 2   foo1(n: number) {}
 3   foo2(s: string) {}
 4   overload foo { foo1, foo2 }
 5
 6   function bar(n: number) {}
 7   function bar(s: string) {}
 8 }
 9
10 let c = new C()
11 let f = c.foo // Compile-time error
12 let b = c.bar // Compile-time error
```

## 7.5 Array Literal (数组字面量)

Array literal is an expression that can be used to create an array or tuple in some cases, with all element values explicitly defined. The syntax of array literal is presented below:

数组字面量是一个表达式，在某些情况下可用于创建数组或元组，所有元素值都被显式定义。数组字面量的语法如下：

```
arrayLiteral : '[' expressionSequence? ']';
expressionSequence : expression (',' expression)* ','?;
```

An array literal is a comma-separated list of initializer expressions enclosed in square brackets '[' and ']'. A trailing comma after the last expression in an array literal is ignored:

数组字面量是一个用方括号 '[' 和 ']' 括起来的、以逗号分隔的初始化表达式列表。数组字面量中最后一个表达式后面的尾随逗号会被忽略：

```
1 let x = [1, 2, 3] // OK
2 let y = [1, 2, 3,] // OK, trailing comma is ignored
```

The number of initializer expressions enclosed in square brackets of the array initializer determines the length of the array to be constructed. If memory is allocated as required for an array literal, then an array of the specified length is created, and all elements of the array are initialized to the values specified by initializer expressions.

数组初始化器方括号中包含的初始化表达式的数量决定了要构造的数组的长度。如果为数组字面量分配了所需的内存，则创建指定长度的数组，数组的所有元素被初始化为初始化表达式指定的值。

On the contrary, the evaluation of an array literal expression completes abruptly if:
- Not enough memory is available for a new array, and OutOfMemoryError is thrown; or
- Some initialization expression completes abruptly.

相反，在以下情况下数组字面量表达式的求值会异常完成：
- 没有足够的内存可用于新数组，抛出 OutOfMemoryError；或
- 某个初始化表达式异常完成。

Initializer expressions are executed from left to right. The n'th expression specifies the value of the n-1'th element of the array.

初始化表达式从左到右执行。第 n 个表达式指定数组第 n-1 个元素的值。

Array literals can be nested (i.e., the initializer expression that specifies an array element can be an array literal if that element is of array type).

数组字面量可以嵌套（即，如果数组元素是数组类型，则指定该数组元素的初始化表达式可以是数组字面量）。

Type of an array literal expression is inferred by the following rules:
- If a context is available, then type is inferred from the context. If successful, then type of an array literal is the inferred type. Otherwise, a compile-time error occurs.
- If no context is available, then type is inferred from the types of array literal elements (see Array Type Inference from Types of Elements).

数组字面量表达式的类型通过以下规则推断：
- 如果上下文可用，则从上下文推断类型。如果成功，数组字面量的类型就是推断出的类型。否则，发生编译时错误。
- 如果没有上下文可用，则从数组字面量元素的类型推断。

### 7.5.1 Array Literal Type Inference from Context (从上下文推断数组字面量类型)

Type of an array literal can be inferred from the context that can be specified as one of the following:
- Explicit type annotation of a variable declaration;
- Left-hand part type of an assignment;
- Explicit return type of a function, a method, or a lambda in a return statement;
- Parameter type in a call;
- Target type of a cast expression; or
- Type of an array element or a class field.

数组字面量的类型可以从上下文中推断，上下文可以是以下之一：
- 变量声明的显式类型注解；
- 赋值的左侧部分类型；
- 函数、方法或 lambda 在 return 语句中的显式返回类型；
- 调用中的参数类型；
- 强制转换表达式的目标类型；或
- 数组元素或类字段的类型。

```
 1 let a: number[] = [1, 2, 3] // OK, variable type in a declaration is used
 2 a = [4, 5] // OK, variable type is used
 3
 4 let b = [1, 2, 3] as number[] // OK, cast target type is used
 5
 6 function min(x: number[]): number {
 7   let m = x[0]
 8   for (let v of x) {
 9     if (v < m) m = v
10   }
11   return m
12 }
13 min([1., 3.14, 0.99]); // OK, parameter type is used
14
15 // Array of array initialization
16 type Matrix = number[][]
17 let m: Matrix = [
18   [1, 2], [3, 4] // OK, element type is used
19 ]
20
21 class aClass {}
22 let b1: Array<aClass> = [new aClass, new aClass]
23 let b2: Array<number> = [1, 2, 3]
24 let b3: FixedArray<number> = [1, 2]
```

A compile-time error occurs if the type specified by context is not one of the following:
- Any; Object; Tuple type; Fixed-size array type; Value array type; Resizable array type; Super interface of a resizable array type; Union type that contains at least one constituent type from the above list.

如果上下文指定的类型不是以下之一，则会发生编译时错误：
- Any; Object; 元组类型; 固定大小数组类型; 值数组类型; 可调整大小数组类型; 可调整大小数组类型的超接口; 包含上述列表中至少一个成员类型的联合类型。

If type used in a context is Any or Object, then Array Type Inference from Types of Elements is used:

如果上下文中使用的类型是 Any 或 Object，则使用从元素类型推断数组类型：

```
1 let a: Object = [1, 2, 3] // OK, array literal is of int[] type
```

If type used in a context is a tuple type, then it is inferred as an array literal type on the following conditions:
- Number of expressions equals the number of constituent types;
- Type of each expression in the array literal is assignable to the constituent type at the respective position.

如果上下文中使用的类型是元组类型，则在以下条件下将其推断为数组字面量类型：
- 表达式的数量等于成员类型的数量；
- 数组字面量中每个表达式的类型在其相应位置上可赋值给成员类型。

```
1 let tuple: [number, string] = [1, "hello"] // OK
2 let incorrect: [number, string] = ["hello", 1] // Compile-time error
```

If type used in a context is a fixed-size array type, and type of each expression is assignable to an array element type, then an array literal is of the specified type.

如果上下文中使用的类型是固定大小数组类型，且每个表达式的类型可赋值给数组元素类型，则数组字面量为指定类型。

```
1 let a: FixedArray<string> = ["hello", "world"] // OK
2 let b: FixedArray<string> = [1, 2] // Compile-time error
3 let c: FixedArray<Object> = [1, "hello"] // OK
```

If type used in a context is a value array type, and type of each expression is assignable to an array element type, then an array literal is of the specified type.

如果上下文中使用的类型是值数组类型，且每个表达式的类型可赋值给数组元素类型，则数组字面量为指定类型。

```
1 let a: ValueArray<int> = [1, 2] // OK
2 let b: ValueArray<double> = [1, 2] // OK
3 let b: ValueArray<int> = [3.14] // Compile-time error
```

If type used in a context is a resizable array type, and type of each expression is assignable to an array element type, then an array literal is of the specified type.

如果上下文中使用的类型是可调整大小数组类型，且每个表达式的类型可赋值给数组元素类型，则数组字面量为指定类型。

```
1 let a: Array<string> = ["aa", "bb"] // OK
2 let b: string[] = ["aa", "bb"] // OK
3 let c: readonly string[] = ["aa", "bb"] // OK
4 let d: string[] = ["aa", 2] // Compile-time error
5 let o: Object[] = ["aa", 2] // OK
```

If type used in a context is an interface I:
- If I is a generic super interface of a resizable array type with the single type parameter I\<T\>, then an array literal is considered as an instance of Array\<T\>;
- If I is a non-generic super interface of a resizable array type, then an array literal type is evaluated by using Array Type Inference from Types of Elements, and then inferred as I;
- Otherwise, a compile-time error occurs.

如果上下文中使用的类型是接口 I：
- 如果 I 是可调整大小数组类型的泛型超接口，具有单个类型参数 I\<T\>，则数组字面量被视为 Array\<T\> 的实例；
- 如果 I 是可调整大小数组类型的非泛型超接口，则数组字面量类型通过使用从元素类型推断数组类型来求值，然后推断为 I；
- 否则，发生编译时错误。

```
1 interface SomeI {}
2 let a = [1, 2] as SomeI // Compile-time error
3 let b: ConcatArray<number> = [1, 2] // OK
4 let c: ConcatArray<string> = [1, 2] // Compile-time error
5 let d: ArrayLike<Object> = [1, "aa"] // OK
```

If a type used in a context is a union type, then the step Array Literal Type Inference from Context is taken repetitively trying to use each type of the union type as the context. If only a single type is inferred, then this single type is used as the type of the literal. Otherwise, a compile-time error occurs.

如果上下文中使用的类型是联合类型，则重复执行从上下文推断数组字面量类型的步骤，尝试将联合类型的每种类型作为上下文。如果只推断出一种类型，则使用该类型作为字面量的类型。否则，发生编译时错误。

```
 1 let union_1: string[] | [int, int] = [1, 2] // OK, literal type is a tuple [int, int]
 2 let union_2: number[] | [number, number] = [1, 2] // Error, both match
 3 let union_3: (number | string)[] | [(number | string), number] = ["xxx", 2] // Error
 4 let union_4: (number | string)[] | [(number | string), number] | string = "xxx" // OK
 5 let union_5: (number | string)[] | [(number | string), number, boolean] | string = [5, 5] // OK
```

### 7.5.2 Array Type Inference from Types of Elements (从元素类型推断数组类型)

Where no context is set, the type of array literal [expr1, ..., exprN] is inferred from the initialization expression instead by using the following algorithm:

在没有设置上下文的情况下，数组字面量 [expr1, ..., exprN] 的类型改为从初始化表达式推断，使用以下算法：

1. If array literal (N == 0) includes no element, then the type of the array literal cannot be inferred, and a compile-time error occurs.
   如果数组字面量不包含元素，则无法推断类型，发生编译时错误。
2. If at least one element of an expression type cannot be determined, then a compile-time error occurs.
   如果至少有一个元素的类型无法确定，则发生编译时错误。
3. If all initialization expressions are of the identical type T, then the array literal type is T[].
   如果所有初始化表达式的类型都相同为 T，则数组字面量类型为 T[]。
4. If each initialization expression is of a numeric type, then the array literal type is number[].
   如果每个初始化表达式都是数值类型，则数组字面量类型为 number[]。
5. Otherwise, the array literal type is constructed as (T1 | ... | TN)[], where Ti is the type of expri, with literal types replaced by their super types and union types normalized.
   否则，数组字面量类型构造为 (T1 | ... | TN)[]，其中字面量类型替换为其超类型并规范化联合类型。

```
1 type A = number
2 let u: "A" | "B" = "A"
3 let a = [] // Compile-time error, type cannot be inferred
4 let b = ["a"] // type is string[]
5 let c = [1, 2, 3] // type is int[]
6 let d = [1, 2.1, 3] // type is number[]
7 let e = ["a" + "b", 1, 3.14] // type is (string | number)[]
8 let f = [u] // type is string[]
9 let g = [(): void => {}, new A()] // type is (() => void | A)[]
```
## 7.6 Object Literal (对象字面量)

Object literal is an expression that can be used to create a class instance. In many cases it is more convenient to use an object literal in place of a class instance creation expression (see New Expressions). A special form of object literal called a record literal is used to create an instance of Record Utility Type.

对象字面量是一个表达式，可用于创建类实例。在许多情况下，使用对象字面量代替类实例创建表达式更方便。一种称为记录字面量的特殊形式的对象字面量用于创建 Record 工具类型的实例。

```
objectLiteral : '{' objectLiteralMembers? '}';
objectLiteralMembers : objectLiteralMember (',' objectLiteralMember)* ','?;
objectLiteralMember : objectLiteralField | objectLiteralMethod;
objectLiteralField : identifier ':' expression;
objectLiteralMethod : identifier typeParameters? signature block;
````

An object literal is written as a comma-separated list of members enclosed in curly braces. A trailing comma after the last member is ignored. Each member can be either a field or a method.

对象字面量写作用花括号括起来的以逗号分隔的成员列表。最后一个成员后面的尾随逗号会被忽略。每个成员可以是字段或方法。

```
1 class Person { name: string = ""; age: number = 0 }
2 let b: Person = {name: "Bob", age: 25}
3 let a: Person = {name: "Alice", age: 18,} // OK, trailing comma ignored
4 let c: Person | number = {name: "Mary", age: 17} // type is Person
````

Type of an object literal expression is always some class C inferred from the context. A compile-time error occurs if type cannot be inferred, inferred type is not class or interface, context is union type fitting multiple types, or new member is declared.

对象字面量表达式的类型始终是从上下文推断的某个类 C。如果类型无法推断、推断类型不是类或接口、上下文是适合多种类型的联合类型、或声明了新成员，则发生编译时错误。

### 7.6.1 Object Literal of Class Type (类类型的对象字面量)

If class type C is inferred from the context, then type of an object literal is C. The identifier must name an accessible field of C. Only fields with default values can be skipped. Class C must have a parameterless or all-optional-parameter constructor. Readonly fields cannot be explicitly set. Setters can be used in object literals.

如果从上下文推断出类类型 C，则对象字面量的类型为 C。标识符必须命名 C 的可访问字段。只有具有默认值的字段可以省略。类 C 必须有无参或全可选参数的构造函数。Readonly 字段不能显式设置。Setter 可以在对象字面量中使用。

### 7.6.2 Object Literal of Interface Type (接口类型的对象字面量)

If interface type I is inferred, type is an anonymous class created for I. Optional properties can be skipped (set to undefined). Non-optional properties cannot be skipped. Must implement all interface methods without default implementation. Can optionally override methods with default implementation.

如果推断出接口类型 I，则类型是为 I 创建的匿名类。可选属性可以省略（设为 undefined）。非可选属性不能省略。必须实现所有没有默认实现的接口方法。可以选择性地覆盖有默认实现的方法。

### 7.6.3 Object Literal of Record Type (Record 类型的对象字面量)

Record< Key, Value> uses a special form of object literal with key-value pairs. If Key is a union of literal types, all variants must be listed. Spread expressions can populate from other Records.

Record< Key, Value> 使用键值对形式的特殊对象字面量。如果 Key 是字面量类型的联合，必须列出所有变体。展开表达式可以从其他 Record 填充。

### 7.6.4 Object Literal Evaluation (对象字面量的求值)

Steps: 1) Call parameterless constructor; 2) Process fields left-to-right, evaluating and assigning each. Completes normally if instance created, constructor executed, and all fields initialized.

步骤：1) 调用无参构造函数；2) 从左到右处理字段，求值并赋值每个字段。如果实例创建成功、构造函数执行成功且所有字段初始化，则正常完成。

## 7.7 Spread Expression (展开表达式)

Spread expression can be used only within array literals, argument passing (rest parameters), or Record type object literals. The expression must be of iterable or tuple type. Spread expression generates a sequence of values, while rest parameter receives values.

展开表达式只能在数组字面量、参数传递（剩余参数）或 Record 类型的对象字面量中使用。表达式必须是可迭代或元组类型。展开表达式生成值序列，而剩余参数接收值。

Spread expression always copies values from original arrays. The readonly attribute of source does not affect the target. Supports both fixed-size and resizable arrays, and tuples.

展开表达式始终从原始数组复制值。源数组的 readonly 属性不影响目标。同时支持固定大小和可调整大小数组以及元组。

> **Note (注意)** If an argument is spread at the call site, the corresponding parameter must be of the rest kind. Spreading into non-optional parameters causes a compile-time error.

如果在调用点展开参数，相应的参数必须是剩余类型。展开到非可选参数会导致编译时错误。

## 7.8 Parenthesized Expression (括号表达式)

```
parenthesizedExpression : '(' expression ')';
````

Type and value of a parenthesized expression are the same as those of the contained expression.

括号表达式的类型和值与其包含的表达式相同。

## 7.9 this Expression (this 表达式)

The keyword this denotes a reference to the object for which the instance method is called, or the object being constructed. In a lambda body, this refers to the enclosing class/interface type, not the surrounding object literal type.

关键字 this 表示对调用实例方法的对象或正在构造的对象的引用。在 lambda 体中，this 引用外层类/接口类型，而不是周围对象字面量类型。

## 7.10 Field Access Expression (字段访问表达式)

```
fieldAccessExpression : objectReference ('.' | '?.') identifier;
````

Accesses static or instance fields. Safe field access uses '?.'. Object reference must be non-nullish type T. Identifier must refer to accessible member field in T.

访问静态或实例字段。安全字段访问使用 '?.'。对象引用必须是非空值类型 T。标识符必须引用 T 中可访问的成员字段。

### 7.10.1 Accessing Static Fields (访问静态字段)
Uses typeReference form. Result is variable (if not readonly) or value (if readonly).
使用 typeReference 形式。结果为变量（非 readonly）或值（readonly）。

### 7.10.2 Accessing Current Object Fields (访问当前对象字段)
Uses primaryExpression form. Result can be variable, value, getter call, or setter call.
使用 primaryExpression 形式。结果可以是变量、值、getter 调用或 setter 调用。

### 7.10.3 Accessing SuperClass Accessors (访问超类访问器)
super.identifier accesses superclass accessors only, not fields.
super.identifier 只访问超类访问器，不访问字段。

## 7.11 Method Call Expression (方法调用表达式)

```
methodCallExpression : objectReference ('.' | '?.') identifier typeArguments? callArguments;
````

Calls static methods, instance methods, or functions with receiver. Three compile-time steps: select type, select entity, check modifiers.

调用静态方法、实例方法或带接收者的函数。三个编译时步骤：选择类型、选择实体、检查修饰符。

## 7.12 Function Call Expression (函数调用表达式)

```
functionCallExpression : expression ('?.' | typeArguments)? callArguments;
````

Calls functions, function-type variables, or lambdas. With '?.', safely handles nullish values. Type is the return type of the function.

调用函数、函数类型变量或 lambda。使用 '?.' 安全处理空值。类型是函数的返回类型。

## 7.13 Indexing Expressions (索引表达式)

```
indexingExpression : expression ('?.')? '[' expression ']';
````

Accesses array elements, string characters, and Record values. With '?.', safely handles nullish objects.

访问数组元素、字符串字符和 Record 值。使用 '?.' 安全处理空值对象。

### 7.13.1 Array Indexing Expression (数组索引表达式)
Index must be byte, short, or int. Out-of-bounds throws RangeError.
索引必须是 byte、short 或 int。越界抛出 RangeError。

### 7.13.2 String Indexing Expression (字符串索引表达式)
Index must be integer type. Strings are immutable - cannot assign by index.
索引必须是整数类型。字符串是不可变的——不能通过索引赋值。

### 7.13.3 Record Indexing Expression (Record 索引表达式)
If Key is literal union: index must be listed literal, result is Value. Otherwise: result is Value | undefined. Supports dot notation for string keys.
如果 Key 是字面量联合：索引必须是列出的字面量，结果为 Value。否则：结果为 Value | undefined。支持字符串键的点表示法。

## 7.14 Chaining Operator (链式运算符)

The chaining operator '?.' safely accesses nullish types. If expr evaluates to undefined or null, evaluation stops and result is undefined. Type becomes undefined | T. Allowed only for instance methods, not static. Cannot be used where a variable is expected.

链式运算符 '?.' 安全地访问空值类型。如果 expr 求值为 undefined 或 null，求值停止，结果为 undefined。类型变为 undefined | T。只允许用于实例方法，不允许用于静态方法。不能在期望变量的地方使用。

## 7.15 New Expressions (new 表达式)

```
newClassInstance : 'new' typeReference typeArguments? arguments?;
````

Creates new class instances. Calls constructor with specified arguments. typeReference must not be a type parameter. If used as method call object reference, empty parentheses are required.

创建新的类实例。使用指定参数调用构造函数。typeReference 不能是类型参数。如果用作方法调用的对象引用，则需要空括号。

## 7.16 instanceof Expression (instanceof 表达式)

Returns boolean. true if actual type is subtype of T. Generic types checked against erased type. Result used for smart cast. Compile-time warning if always true/false.

返回 boolean。如果实际类型是 T 的子类型则为 true。泛型类型针对擦除类型检查。结果用于智能强制转换。如果始终为 true/false 则发出编译时警告。

## 7.17 Cast Expression (强制转换表达式)

```
castExpression : expression 'as' type;
````

Type is always the target type. Two cases: type inference (for literals/arrays/objects, no runtime error) and runtime checking (checks subtype, throws ClassCastError if not). Smart cast via instanceof makes explicit casts unnecessary in many cases.

类型始终是目标类型。两种情况：类型推断（用于字面量/数组/对象，无运行时错误）和运行时检查（检查子类型，否则抛出 ClassCastError）。通过 instanceof 的智能强制转换在许多情况下使显式转换不必要。

## 7.18 typeof Expression (typeof 表达式)

Returns string. Known at compile time for specific types (string->"string", boolean->"boolean", class/interface->"object", function->"function", null->"object", undefined/void->"undefined", number/double->"number", byte/short/int/long/float->type name, char->"char", enum->base type name). Determined at runtime for Object, union types, and type parameters.

返回 string。在编译时已知特定类型（string->"string"、boolean->"boolean"、类/接口->"object"、函数->"function"、null->"object"、undefined/void->"undefined"、number/double->"number"、byte/short/int/long/float->类型名、char->"char"、枚举->基类型名）。对于 Object、联合类型和类型参数在运行时确定。

## 7.19 Ensure-Not-Nullish Expression (确保非空表达式)

```
ensureNotNullishExpression : '!';
````

e! checks if nullish type e evaluates to nullish. If not null/undefined, returns e's value; otherwise throws NullPointerError. Type is non-nullish variant of e's type.

e! 检查空值类型的 e 是否求值为空值。如果不是 null/undefined，返回 e 的值；否则抛出 NullPointerError。类型是 e 类型的非空值变体。

## 7.20 Nullish-Coalescing Expression (空值合并表达式)

```
nullishCoalescingExpression : expression '??' expression;
````

Checks if left side is nullish: if so, result is right side; if not, result is left side (right not evaluated, operator is lazy). Type is normalized union of non-nullish left type and right type. Cannot mix with && or || without parentheses.

检查左侧是否为空值：如果是，结果为右侧；如果不是，结果为左侧（右侧不被求值，运算符是惰性的）。类型是左侧非空值类型和右侧类型的规范化联合。不能在没有括号的情况下与 && 或 || 混合使用。

## 7.21 Unary Expressions (一元表达式)

All unary operators except postfix ++/-- group right-to-left. Types: ++/-- keep operand type; unary +/- widen byte/short/int to int; bitwise ~ gives int/long/bigint; logical ! gives boolean.

所有一元运算符（后缀 ++/-- 除外）从右到左分组。类型：++/-- 保持操作数类型；一元 +/- 将 byte/short/int 拓宽为 int；按位 ~ 产生 int/long/bigint；逻辑 ! 产生 boolean。

### 7.21.1 Postfix Increment (后缀递增) - x++ returns old value, then increments
### 7.21.2 Postfix Decrement (后缀递减) - x-- returns old value, then decrements
### 7.21.3 Prefix Increment (前缀递增) - ++x increments, then returns new value
### 7.21.4 Prefix Decrement (前缀递减) - --x decrements, then returns new value
### 7.21.5 Unary Plus (一元加) - widens to int for byte/short/int; identity for others
### 7.21.6 Unary Minus (一元减) - arithmetic negation; NaN->NaN, inf->-inf, +0->-0
### 7.21.7 Bitwise Complement (按位取反) - ~x = (-x)-1; type int/long/bigint
### 7.21.8 Logical Complement (逻辑取反) - !x: true->false, false->true

## 7.22 Binary Expressions (二元表达式)

Form: expression1 op expression2. Type combinations detailed in table (see above for full table). Key rules: numeric types widen to largest; string + anything = string; bigint only with bigint; shift result depends on left operand type.

形式：expression1 op expression2。类型组合详见表格。关键规则：数值类型拓宽到最大类型；string + 任何类型 = string；bigint 只能与 bigint 运算；移位结果取决于左操作数类型。

## 7.23 Multiplicative Expressions (乘法表达式)

### 7.23.1 Multiplication (乘法) - *, commutative, integer associative, IEEE 754 for float
### 7.23.2 Division (除法) - /, integer rounds toward 0, /0 throws ArithmeticError, IEEE 754 for float
### 7.23.3 Remainder (取余) - %, (a/b)*b+(a%b)==a, result sign follows dividend, /0 throws ArithmeticError

## 7.24 Exponentiation Expression (指数表达式) - **, bigint**bigint or numeric->double, 0n**0n=1n

## 7.25 Additive Expressions (加法表达式)

### 7.25.1 String Concatenation (字符串拼接) - if either operand is string, converts other to string
### 7.25.2 Additive Operators for Numeric Types (数值类型的加法运算符) - + for sum, - for difference, widen to largest type

## 7.26 Shift Expressions (移位表达式) - <<, >>, >>>; int uses 5-bit mask (0-31), long uses 6-bit (0-63)

## 7.27 Relational Expressions (关系表达式)

### 7.27.1 Numeric Relational Operators (数值关系运算符) - follows IEEE 754 for float
### 7.27.2 Bigint Relational Operators (Bigint 关系运算符) - bigint with bigint or numeric
### 7.27.3 String Relational Operators (字符串关系运算符) - lexicographic comparison
### 7.27.4 Boolean Relational Operators (布尔关系运算符) - false < true
### 7.27.5 char Relational Operators (char 关系运算符)
### 7.27.6 Enumeration Relational Operators (枚举关系运算符) - same enum type or with base type

## 7.28 Equality Expressions (相等表达式)

== and === differ only for null/undefined. Commutative. Returns boolean.

== 和 === 仅在 null/undefined 上不同。可交换。返回 boolean。

### 7.28.1 Numeric Equality Operators (数值相等运算符) - x!=x only if NaN, +0==-0
### 7.28.2 Function Type Equality Operators (函数类型相等运算符) - same function object + same bounded instance
### 7.28.3 Extended Equality with null or undefined (与 null 或 undefined 的扩展相等) - null==undefined is true, null===undefined is false

## 7.29 Bitwise and Logical Expressions (按位和逻辑表达式)

### 7.29.1 Integer Bitwise Operators (整数按位运算符) - &, ^, | on numeric types; widen to int/long
### 7.29.2 Boolean Logical Operators (布尔逻辑运算符) - &, ^, | on boolean; AND/OR/XOR semantics

## 7.30 Conditional-And Expression (条件与表达式) - &&, short-circuit, fully associative, boolean type

## 7.31 Conditional-Or Expression (条件或表达式) - ||, short-circuit, fully associative, boolean type

## 7.32 Assignment (赋值) - all group right-to-left

### 7.32.1 Simple Assignment Operator (简单赋值运算符) - lhs = rhs, checks assignability and readonly
### 7.32.2 Compound Assignment Operators (复合赋值运算符) - lhs op= rhs equivalent to lhs = (lhs op rhs) as T, evaluated once; ??= only evaluates right if left is null/undefined
### 7.32.3 Left-Hand-Side Expressions (左侧表达式) - variable, parameter, field/setter, array/record element; no ?. or readonly

## 7.33 Ternary Conditional Expressions (三元条件表达式) - condition ? whenTrue : whenFalse, right-to-left, type is union or specific branch if known at compile time

## 7.34 String Interpolation Expressions (字符串插值表达式) - ` ...... `, type string, embedded expressions converted to string

## 7.35 Lambda Expressions (Lambda 表达式)

```
lambdaExpression : annotationUsage? 'async'? lambdaSignature '=>' lambdaBody;
````

### 7.35.1 Lambda Signature (Lambda 签名) - parameters and optional return type, type inference allows omitting annotations
### 7.35.2 Lambda Body (Lambda 体) - expression or block, captures outer variables and this
### 7.35.3 Lambda Expression Type (Lambda 表达式类型) - function type derived from signature
### 7.35.4 Runtime Evaluation of Lambda Expressions (Lambda 表达式的运行时求值) - creates function type instance, captures outer variables (not copies)

```
1 function foo() {
2   let y: int = 1
3   let x = () => { return y + 1 } // y is captured
4   console.log(x()) // Output: 2
5 }
````

```
1 function capturingFunction() {
2   let v: number = 0
3   return (p: number) => { console.log("Previous:", v, "new:", p); v = p }
4 }
5 const func1 = capturingFunction()
6 const func2 = capturingFunction()
7 func1(11) // Previous: 0 new: 11
8 func2(22) // Previous: 0 new: 22
9 func1(33) // Previous: 11 new: 33
````

## 7.36 Constant Expressions (常量表达式)

Constant expressions can be evaluated at compile time. Composed of: literals, constant references, unary +/-/~ /!, cast to numeric, */%+-, shift, relational, equality, bitwise, && ||, ternary, parenthesized.

常量表达式可以在编译时求值。由以下组成：字面量、常量引用、一元 +/-/~ /!、数值强制转换、*/%+-、移位、关系、相等、按位、&& ||、三元、括号。

### 7.36.1 Specifics of Constant Expressions Evaluation (常量表达式求值的特殊性)

Numeric operands: if any double or exponentiation -> double; if any float -> float; otherwise compiler-internal integer (at least 128-bit). Type inference applied after evaluation to assign predefined numeric type.

数值操作数：如果有 double 或指数运算 -> double；如果有 float -> float；否则编译器内部整数（至少 128 位）。求值后应用类型推断以分配预定义数值类型。

```
1 function foo() {
2   const c = 3
3   c > 1 && c * 2 < 8 // numeric subexpressions
4 }
````

Complete (完整)

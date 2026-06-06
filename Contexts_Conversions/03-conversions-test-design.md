# �?�?上下文与转换 �?测试设计文档

---

## 1. 6.1 赋值类上下文（Assignment-like Contexts�?
### 1.1 声明上下文（Declaration Contexts�?
#### 1.1.1 正向测试

| 编号 | 测试�?| 测试描述 | 预期结果 |
|------|--------|----------|----------|
| TC-6.1-001 | 变量声明带显式类型注�?基本类型 | `let x: number = 1` 声明并初始化 | 编译通过，x 类型�?number，值为 1 |
| TC-6.1-002 | 变量声明-string类型 | `const str: string = "done"` | 编译通过，str 类型�?string，值为 "done" |
| TC-6.1-003 | 字段声明-类中字段初始�?| `class C { f: string = "aa" }` | 编译通过，f 字段类型�?string，初始值为 "aa" |
| TC-6.1-004 | 常量声明-带显式类�?| `const PI: number = 3.14` | 编译通过，PI �?number 类型 |
| TC-6.1-005 | 变量声明-bool类型 | `let flag: boolean = true` | 编译通过 |
| TC-6.1-006 | 变量声明-隐式转换（byte→int�?| `let i: int = byteValue` (byteValue �?byte 类型) | 编译通过，隐式宽化转�?|
| TC-6.1-007 | 变量声明-隐式转换（int→long�?| `let l: long = intValue` | 编译通过，隐式宽化转�?|
| TC-6.1-008 | 变量声明-隐式转换（float→double�?| `let d: double = floatValue` | 编译通过，隐式宽化转�?|
| TC-6.1-009 | 字段声明-数值类�?| `class C { count: int = 10 }` | 编译通过 |
| TC-6.1-010 | 变量声明-枚举到数�?| `let v: int = enumValue` (enumValue �?IntegerEnum.b) | 编译通过，v 值为 1 |
| TC-6.1-011 | 变量声明-枚举到string | `let s: string = stringEnumValue` (stringEnum 基类型为 string) | 编译通过 |

#### 1.1.2 负向测试

| 编号 | 测试�?| 测试描述 | 预期结果 |
|------|--------|----------|----------|
| TC-6.1-101 | 类型不匹�?number赋string | `let x: number = "hello"` | 编译时错�?|
| TC-6.1-102 | 类型不匹�?string赋number | `let s: string = 123` | 编译时错�?|
| TC-6.1-103 | 窄化转换-int到byte | `let b: byte = 300`（超�?byte 范围，除非有常量折叠�?| 编译时错误或运行时截�?|
| TC-6.1-104 | 窄化转换-long到int | `let i: int = longValue` (longValue �?long) | 编译时错�?|
| TC-6.1-105 | 窄化转换-double到float | `let f: float = doubleValue` | 编译时错�?|
| TC-6.1-106 | 窄化转换-double到int | `let i: int = 3.14` | 编译时错�?|
| TC-6.1-107 | 不兼容类�?boolean到number | `let n: number = true` | 编译时错�?|
| TC-6.1-108 | 不兼容类�?number到boolean | `let b: boolean = 1` | 编译时错�?|
| TC-6.1-109 | 不兼容类�?对象到基本类�?| `let n: number = {}` | 编译时错�?|
| TC-6.1-110 | 字段声明类型不匹�?| `class C { f: int = "wrong" }` | 编译时错�?|
| TC-6.1-111 | 不兼容的自定义类赋�?| `let c: Cat = new Dog()` | 编译时错�?|

### 1.2 赋值上下文（Assignment Contexts�?
#### 1.2.1 正向测试

| 编号 | 测试�?| 测试描述 | 预期结果 |
|------|--------|----------|----------|
| TC-6.1-201 | 简单赋�?同类�?| `x = str.length` (x: number) | 编译通过 |
| TC-6.1-202 | 对象字段赋�?| `new C().f = "bb"` | 编译通过 |
| TC-6.1-203 | 赋�?宽化转换 | `let l: long; l = intValue` | 编译通过，隐式宽�?|
| TC-6.1-204 | 赋�?short到int | `let i: int; i = shortValue` | 编译通过 |
| TC-6.1-205 | 赋�?byte到double | `let d: double; d = byteValue` | 编译通过 |
| TC-6.1-206 | 赋�?枚举到数�?| `let v: int; v = IntegerEnum.b` | 编译通过 |
| TC-6.1-207 | 赋�?string枚举到string | `let s: string; s = StringEnum.a` | 编译通过 |
| TC-6.1-208 | 链式赋�?同类�?| `a = b = 5` (a, b 均为 int) | 编译通过 |
| TC-6.1-209 | 数组元素赋�?| `arr[0] = 10` (arr: number[]) | 编译通过 |

#### 1.2.2 负向测试

| 编号 | 测试�?| 测试描述 | 预期结果 |
|------|--------|----------|----------|
| TC-6.1-301 | 赋值类型不匹配 | `let x: string; x = 123` | 编译时错�?|
| TC-6.1-302 | 赋值窄化转�?| `let b: byte; b = 300` | 编译时错�?|
| TC-6.1-303 | 赋值不兼容类型 | `let s: string; s = true` | 编译时错�?|
| TC-6.1-304 | 对final/const变量赋�?| `const x: int = 1; x = 2` | 编译时错�?|
| TC-6.1-305 | 赋值到不可达字�?| 对不存在字段赋�?| 编译时错�?|
| TC-6.1-306 | 赋�?long到int | `let i: int; i = longValue` | 编译时错�?|
| TC-6.1-307 | 赋�?double到byte | `let b: byte; b = doubleValue` | 编译时错�?|

### 1.3 调用上下文（Call Contexts�?
#### 1.3.1 正向测试

| 编号 | 测试�?| 测试描述 | 预期结果 |
|------|--------|----------|----------|
| TC-6.1-401 | 函数调用-实参到形参同类型 | `function foo(s: string) {}; foo("hello")` | 编译通过 |
| TC-6.1-402 | 函数调用-宽化转换 | `function foo(l: long) {}; foo(byteValue)` | 编译通过，byte→long |
| TC-6.1-403 | 函数调用-宽化int→double | `function bar(d: double) {}; bar(intValue)` | 编译通过 |
| TC-6.1-404 | 函数调用-宽化float→double | `function bar(d: double) {}; bar(floatValue)` | 编译通过 |
| TC-6.1-405 | 泛型函数调用-类型推断 | `function foo<T1, T2>(p1: T1, p2: T2) {}; foo(1, "a")` | 编译通过，T1=number, T2=string |
| TC-6.1-406 | 方法调用-参数隐式转换 | 方法参数接收宽化数�?| 编译通过 |
| TC-6.1-407 | 构造函数调�?参数匹配 | `new SomeClass(intValue)`，构造函数参数为 long | 编译通过 |
| TC-6.1-408 | Lambda调用-参数传�?| `(x: int) => x + 1` 传入 byte | 编译通过 |
| TC-6.1-409 | 多参数函�?混合类型 | 多参数函数调用，部分需宽化 | 编译通过 |

#### 1.3.2 负向测试

| 编号 | 测试�?| 测试描述 | 预期结果 |
|------|--------|----------|----------|
| TC-6.1-501 | 函数调用-参数类型不匹�?| `function foo(s: string) {}; foo(123)` | 编译时错�?|
| TC-6.1-502 | 函数调用-参数数量不足 | `function foo(a: int, b: int) {}; foo(1)` | 编译时错�?|
| TC-6.1-503 | 函数调用-参数过多 | `function foo(a: int) {}; foo(1, 2)` | 编译时错�?|
| TC-6.1-504 | 函数调用-窄化参数 | `function foo(b: byte) {}; foo(intValue)` | 编译时错�?|
| TC-6.1-505 | 方法调用-不匹�?| 调用方法时传入不兼容类型参数 | 编译时错�?|
| TC-6.1-506 | 构造函数调�?参数不匹�?| `new SomeClass("wrong")` 当构造函数期�?int | 编译时错�?|

### 1.4 返回上下文（Return Contexts�?
#### 1.4.1 正向测试

| 编号 | 测试�?| 测试描述 | 预期结果 |
|------|--------|----------|----------|
| TC-6.1-601 | 函数返回-同类�?| `function foo(): int { return 1 }` | 编译通过 |
| TC-6.1-602 | 函数返回-宽化转换 | `function foo(): long { return byteValue }` | 编译通过 |
| TC-6.1-603 | 函数返回-int→double | `function foo(): double { return intValue }` | 编译通过 |
| TC-6.1-604 | 方法返回-枚举到数�?| `function foo(): int { return IntegerEnum.a }` | 编译通过 |
| TC-6.1-605 | Lambda返回-宽化 | `let f = (): long => byteValue` | 编译通过 |

#### 1.4.2 负向测试

| 编号 | 测试�?| 测试描述 | 预期结果 |
|------|--------|----------|----------|
| TC-6.1-701 | 函数返回-类型不匹�?| `function foo(): string { return 123 }` | 编译时错�?|
| TC-6.1-702 | 函数返回-窄化转换 | `function foo(): byte { return intValue }` | 编译时错�?|
| TC-6.1-703 | 函数返回-缺少返回�?| `function foo(): int { }` | 编译时错�?|
| TC-6.1-704 | 函数返回-不兼容类�?| `function foo(): int { return "hello" }` | 编译时错�?|
| TC-6.1-705 | 函数返回-double到int | `function foo(): int { return 3.14 }` | 编译时错�?|

### 1.5 复合字面量上下文（Composite Literal Contexts�?
#### 1.5.1 正向测试

| 编号 | 测试�?| 测试描述 | 预期结果 |
|------|--------|----------|----------|
| TC-6.1-801 | 数组字面�?同类型元�?| `let a: number[] = [str.length, 11]` | 编译通过 |
| TC-6.1-802 | 数组字面�?宽化元素 | `let a: double[] = [1, 2, 3]` (int→double) | 编译通过 |
| TC-6.1-803 | 对象字面�?字段匹配 | `let obj: SomeInterface = { field1: "a", field2: 1 }` | 编译通过 |
| TC-6.1-804 | 数组字面�?混合宽化 | `let a: long[] = [byteVal, shortVal, intVal]` | 编译通过 |

#### 1.5.2 负向测试

| 编号 | 测试�?| 测试描述 | 预期结果 |
|------|--------|----------|----------|
| TC-6.1-901 | 数组字面�?元素类型不匹�?| `let a: number[] = ["hello", 11]` | 编译时错�?|
| TC-6.1-902 | 数组字面�?窄化元素 | `let a: byte[] = [300, 400]` | 编译时错�?|
| TC-6.1-903 | 对象字面�?缺少必需字段 | `let obj: SomeInterface = {}` (缺少必需字段) | 编译时错�?|
| TC-6.1-904 | 对象字面�?字段类型不匹�?| `let obj: {f: string} = {f: 123}` | 编译时错�?|
| TC-6.1-905 | 对象字面�?多余字段 | 对象字面量包含接口未定义的字�?| 编译时错误（严格模式�?|

---

## 2. 6.2 字符串运算符上下文（String Operator Contexts�?
### 2.1 正向测试

| 编号 | 测试�?| 测试描述 | 预期结果 |
|------|--------|----------|----------|
| TC-6.2-001 | 整数+字符�?| `"" + 123` �?`"123"` | 输出 "123" |
| TC-6.2-002 | 字符�?整数 | `"value is " + 123` | 输出 "value is 123" |
| TC-6.2-003 | 整数+字符串（整数在前�?| `15 + " steps"` | 输出 "15 steps" |
| TC-6.2-004 | BigInt+字符�?| `"BigInt is " + 123n` | 输出 "BigInt is 123" |
| TC-6.2-005 | null+字符�?| `"" + null` | 输出 "null" |
| TC-6.2-006 | undefined+字符�?| `"" + undefined` | 输出 "undefined" |
| TC-6.2-007 | boolean true+字符�?| `"" + true` | 输出 "true" |
| TC-6.2-008 | boolean false+字符�?| `"" + false` | 输出 "false" |
| TC-6.2-009 | 浮点�?字符�?| `"" + 3.14` | 输出 "3.14" |
| TC-6.2-010 | 浮点科学计数�?字符�?| `"" + 1.5e-10` | 输出科学计数法表�?|
| TC-6.2-011 | 负整�?字符�?| `"" + (-42)` | 输出 "-42" |
| TC-6.2-012 | �?字符�?| `"" + 0` | 输出 "0" |
| TC-6.2-013 | string枚举+字符�?| `"" + StringEnum.a` | 输出 "a" |
| TC-6.2-014 | nullish变量(null)+字符�?| `let x: string \| null = null; "string is " + x` | 输出 "string is null" |
| TC-6.2-015 | nullish变量(undefined)+字符�?| `let x: string \| null \| undefined = undefined; "string is " + x` | 输出 "string is undefined" |
| TC-6.2-016 | 引用类型+字符�?| `"" + someObject` (调用 toString()) | 输出 someObject.toString() 的结�?|
| TC-6.2-017 | 枚举(非string�?+字符�?| `"" + IntegerEnum.b` (整数枚举) | 调用 toString() 得到结果 |
| TC-6.2-018 | byte+字符�?| `"" + byteValue` | 输出 byte 的十进制字符�?|
| TC-6.2-019 | short+字符�?| `"" + shortValue` | 输出 short 的十进制字符�?|
| TC-6.2-020 | long+字符�?| `"" + longValue` | 输出 long 的十进制字符�?|
| TC-6.2-021 | 多次字符串拼�?| `"a" + 1 + "b" + 2` | 输出 "a1b2" |
| TC-6.2-022 | 连续数�?字符�?| `1 + 2 + "3"` | 输出 "33"（先�?+2=3，再拼接�?|
| TC-6.2-023 | 字符�?连续数�?| `"1" + 2 + 3` | 输出 "123"（从左到右依次拼接） |
| TC-6.2-024 | 负浮点数+字符�?| `"" + (-3.14)` | 输出 "-3.14" |
| TC-6.2-025 | 正零/负零+字符�?| `"" + (+0)` �?`"" + (-0)` | 输出 "0" |
| TC-6.2-026 | Infinity+字符�?| `"" + Infinity` | 输出 "Infinity" |
| TC-6.2-027 | NaN+字符�?| `"" + NaN` | 输出 "NaN" |

### 2.2 负向测试

| 编号 | 测试�?| 测试描述 | 预期结果 |
|------|--------|----------|----------|
| TC-6.2-101 | 纯数�?无字符串�?| `123 + 456`（两边均非string�?| 不触发字符串上下文，执行数值加�?|
| TC-6.2-102 | void类型+字符�?| `"" + voidExpression` | 编译时错误或按引用类型toString()处理 |
| TC-6.2-103 | 函数类型+字符�?| `"" + someFunction` | 编译时错误或调用 toString() |
| TC-6.2-104 | Symbol+字符�?| `"" + Symbol("s")` | 编译时错误（Symbol 不能隐式�?string�?|
| TC-6.2-105 | 不兼容类�?字符�?| 某些无法 toString 的类型拼�?| 编译时错�?|

### 2.3 边界测试

| 编号 | 测试�?| 测试描述 | 预期结果 |
|------|--------|----------|----------|
| TC-6.2-201 | 最大整�?字符�?| `"" + Number.MAX_SAFE_INTEGER` | 输出 "9007199254740991" |
| TC-6.2-202 | 最小整�?字符�?| `"" + Number.MIN_SAFE_INTEGER` | 输出 "-9007199254740991" |
| TC-6.2-203 | 极大浮点�?字符�?| `"" + Number.MAX_VALUE` | 输出字符串表�?|
| TC-6.2-204 | 极小浮点�?字符�?| `"" + Number.MIN_VALUE` | 输出字符串表�?|
| TC-6.2-205 | 高精度浮点数+字符�?| `"" + 3.141592653589793238` | 不丢失信息的十进制表�?|
| TC-6.2-206 | 空字符串+null | `"" + null` | 输出 "null" |
| TC-6.2-207 | 空字符串+空字符串 | `"" + ""` | 输出 ""（纯字符串拼接） |
| TC-6.2-208 | 长字符串拼接 | 多次循环拼接大量字符�?| 正常执行，内存不溢出 |

---

## 3. 6.3 数值运算符上下文（Numeric Operator Contexts�?
### 3.1 一�?二元算术运算的隐式转�?
#### 3.1.1 正向测试

| 编号 | 测试�?| 测试描述 | 预期结果 |
|------|--------|----------|----------|
| TC-6.3-001 | byte+int运算 | `byteValue + intValue` | byte 宽化�?int，结果为 int |
| TC-6.3-002 | short+long运算 | `shortValue + longValue` | short 宽化�?long，结果为 long |
| TC-6.3-003 | int+float运算 | `intValue * floatValue` | int 宽化�?float，结果为 float |
| TC-6.3-004 | int+double运算 | `intValue + doubleValue` | int 宽化�?double，结果为 double |
| TC-6.3-005 | float+double运算 | `floatValue - doubleValue` | float 宽化�?double，结果为 double |
| TC-6.3-006 | 一元负�?byte | `-byteValue` | byte 提升�?int，结果为 int |
| TC-6.3-007 | 一元正�?short | `+shortValue` | short 提升�?int |
| TC-6.3-008 | 幂运�?int^int | `intValue ** intValue` | 结果�?int |
| TC-6.3-009 | 幂运�?int^double | `intValue ** doubleValue` | int 宽化�?double，结果为 double |
| TC-6.3-010 | 乘法-byte*short | `byteValue * shortValue` | 两者均提升�?int，结果为 int |
| TC-6.3-011 | 移位运算 | `intValue << longValue` | �?shift 规则处理 |
| TC-6.3-012 | 位运�?byte\|short | `byteValue \| shortValue` | 均提升为 int |
| TC-6.3-013 | 枚举在数值上下文 | `IntegerEnum.a + 1` | 枚举按基类型 int 处理 |
| TC-6.3-014 | 按位与操�?| `intValue & shortValue` | short 提升�?int |
| TC-6.3-015 | 条件与操�?| 数值参与的条件运算 | 正确转换 |
| TC-6.3-016 | 复合运算 byte+=int | `byteValue += intValue` | 需显式或按规则转换 |

#### 3.1.2 负向测试

| 编号 | 测试�?| 测试描述 | 预期结果 |
|------|--------|----------|----------|
| TC-6.3-101 | string参与算术运算 | `intValue + "hello"` | 按字符串上下文处理，不按数�?|
| TC-6.3-102 | boolean参与算术运算 | `intValue + true` | 编译时错�?|
| TC-6.3-103 | string枚举在数值上下文 | `StringEnum.a + 1` | 编译时错误（基类型不是数值） |
| TC-6.3-104 | null在数值上下文 | `null + 1` | 编译时错�?|
| TC-6.3-105 | 对象在数值上下文 | `{} + 1` | 编译时错�?|

### 3.2 关系和相等操作数的数值转换（6.3.1�?
#### 3.2.1 正向测试

| 编号 | 测试�?| 测试描述 | 预期结果 |
|------|--------|----------|----------|
| TC-6.3-201 | int < long比较 | `if (intValue < longValue)` | int 宽化�?long，比较正�?|
| TC-6.3-202 | long < int比较 | `if (longValue < intValue)` | int 宽化�?long |
| TC-6.3-203 | byte < int比较 | `if (byteValue < intValue)` | byte 宽化�?int |
| TC-6.3-204 | float > double比较 | `if (floatValue > doubleValue)` | float 宽化�?double |
| TC-6.3-205 | int == double比较 | `if (intValue == doubleValue)` | int 宽化�?double |
| TC-6.3-206 | int != long比较 | `if (intValue != longValue)` | int 宽化�?long |
| TC-6.3-207 | byte <= short比较 | `if (byteValue <= shortValue)` | 两者提升为 int |
| TC-6.3-208 | long >= float比较 | `if (longValue >= floatValue)` | 两者转换至 float |
| TC-6.3-209 | 枚举 < int比较 | `if (IntegerEnum.a < intValue)` | 枚举基类型为 int，正常比�?|
| TC-6.3-210 | 枚举 == 枚举比较 | `if (IntegerEnum.a == IntegerEnum.b)` | 同类型枚举比�?|
| TC-6.3-211 | byte > byte比较 | `if (byteA > byteB)` | 同类型比�?|
| TC-6.3-212 | 0.0 == -0.0比较 | `if (0.0 == -0.0)` | true |
| TC-6.3-213 | NaN相关比较 | `NaN < 1`, `NaN > 1`, `NaN == NaN` | 均为 false |

#### 3.2.2 负向测试

| 编号 | 测试�?| 测试描述 | 预期结果 |
|------|--------|----------|----------|
| TC-6.3-301 | string < int比较 | `if ("hello" < 5)` | 编译时错�?|
| TC-6.3-302 | boolean > int比较 | `if (true > 1)` | 编译时错�?|
| TC-6.3-303 | string枚举 < int比较 | `if (StringEnum.a < 1)` | 编译时错�?|
| TC-6.3-304 | null == int比较 | `if (null == 0)` | 编译时错�?|
| TC-6.3-305 | 对象 < int比较 | `if (obj < 5)` | 编译时错�?|

### 3.3 char 转换用于关系和相等操作数�?.3.2�?
#### 3.3.1 正向测试

| 编号 | 测试�?| 测试描述 | 预期结果 |
|------|--------|----------|----------|
| TC-6.3-401 | char < byte比较 | `c < b` (c:char, b:byte) | c �?b 都转�?int |
| TC-6.3-402 | char < int比较 | `c < i` (c:char, i:int) | c 转为 int |
| TC-6.3-403 | char < long比较 | `c < l` (c:char, l:long) | c 转为 long |
| TC-6.3-404 | char < double比较 | `c < d` (c:char, d:double) | c 转为 double |
| TC-6.3-405 | char == byte比较 | `c == b` | c �?b 都转�?int |
| TC-6.3-406 | char == int比较 | `c == i` | c 转为 int |
| TC-6.3-407 | char == long比较 | `c == l` | c 转为 long |
| TC-6.3-408 | char > double比较 | `c > d` | c 转为 double |
| TC-6.3-409 | char <= float比较 | `c <= f` (f:float) | c 转为 float |
| TC-6.3-410 | char与char比较 | `c1 < c2` (c1, c2: char) | 同类型比�?|

#### 3.3.2 负向测试

| 编号 | 测试�?| 测试描述 | 预期结果 |
|------|--------|----------|----------|
| TC-6.3-501 | char < string比较 | `c < "a"` | 编译时错�?|
| TC-6.3-502 | char == boolean比较 | `c == true` | 编译时错�?|
| TC-6.3-503 | char == null比较 | `c < null` | 编译时错�?|
| TC-6.3-504 | char < object比较 | `c < {}` | 编译时错�?|

---

## 4. 6.4 隐式转换（Implicit Conversions�?
### 4.1 宽化数值转换（6.4.1�?
#### 4.1.1 正向测试

| 编号 | 测试�?| 测试描述 | 预期结果 |
|------|--------|----------|----------|
| TC-6.4-001 | byte→short | `let s: short = byteValue` | 编译通过 |
| TC-6.4-002 | byte→int | `let i: int = byteValue` | 编译通过 |
| TC-6.4-003 | byte→long | `let l: long = byteValue` | 编译通过 |
| TC-6.4-004 | byte→float | `let f: float = byteValue` | 编译通过 |
| TC-6.4-005 | byte→double | `let d: double = byteValue` | 编译通过 |
| TC-6.4-006 | short→int | `let i: int = shortValue` | 编译通过 |
| TC-6.4-007 | short→long | `let l: long = shortValue` | 编译通过 |
| TC-6.4-008 | short→float | `let f: float = shortValue` | 编译通过 |
| TC-6.4-009 | short→double | `let d: double = shortValue` | 编译通过 |
| TC-6.4-010 | int→long | `let l: long = intValue` | 编译通过 |
| TC-6.4-011 | int→float | `let f: float = intValue` | 编译通过（可能精度损失，但不报错�?|
| TC-6.4-012 | int→double | `let d: double = intValue` | 编译通过 |
| TC-6.4-013 | long→float | `let f: float = longValue` | 编译通过 |
| TC-6.4-014 | long→double | `let d: double = longValue` | 编译通过 |
| TC-6.4-015 | float→double | `let d: double = floatValue` | 编译通过 |
| TC-6.4-016 | byte边界值→long | byte(127) �?long | 值保�?127 |
| TC-6.4-017 | byte边界值→double | byte(-128) �?double | 值保�?-128.0 |
| TC-6.4-018 | int最大值→long | int(2147483647) �?long | 值保�?2147483647 |
| TC-6.4-019 | int→float精度测试 | �?int 值转 float | IEEE 754 舍入到最近，可能精度损失 |
| TC-6.4-020 | long→float精度测试 | �?long 值转 float | IEEE 754 舍入到最�?|
| TC-6.4-021 | 宽化不导致运行时错误 | 所有宽化转�?| 永不抛异�?|

#### 4.1.2 负向测试

| 编号 | 测试�?| 测试描述 | 预期结果 |
|------|--------|----------|----------|
| TC-6.4-101 | short→byte（窄化） | `let b: byte = shortValue` | 编译时错�?|
| TC-6.4-102 | int→byte（窄化） | `let b: byte = intValue` | 编译时错�?|
| TC-6.4-103 | int→short（窄化） | `let s: short = intValue` | 编译时错�?|
| TC-6.4-104 | long→int（窄化） | `let i: int = longValue` | 编译时错�?|
| TC-6.4-105 | long→short（窄化） | `let s: short = longValue` | 编译时错�?|
| TC-6.4-106 | long→byte（窄化） | `let b: byte = longValue` | 编译时错�?|
| TC-6.4-107 | float→int（窄化） | `let i: int = floatValue` | 编译时错�?|
| TC-6.4-108 | float→long（窄化） | `let l: long = floatValue` | 编译时错�?|
| TC-6.4-109 | double→float（窄化） | `let f: float = doubleValue` | 编译时错�?|
| TC-6.4-110 | double→int（窄化） | `let i: int = doubleValue` | 编译时错�?|
| TC-6.4-111 | double→long（窄化） | `let l: long = doubleValue` | 编译时错�?|

#### 4.1.3 边界测试

| 编号 | 测试�?| 测试描述 | 预期结果 |
|------|--------|----------|----------|
| TC-6.4-201 | byte最大�?127)→各类型 | 验证值在所有宽化类型中保持不变 | 通过 |
| TC-6.4-202 | byte最小�?-128)→各类型 | 验证负值转换正�?| 通过 |
| TC-6.4-203 | int最大�?2147483647)→float | IEEE 754 舍入 | 可能损失最低有效位 |
| TC-6.4-204 | int最大�?2147483647)→double | double 可精确表�?| 精确 |
| TC-6.4-205 | long最大值→float | 大值转 float | IEEE 754 舍入到最�?|
| TC-6.4-206 | long最大值→double | 大值转 double | IEEE 754 舍入到最�?|
| TC-6.4-207 | int→float 2^24+1 精度测试 | `16777217` �?float | 精度损失，舍入到最�?|
| TC-6.4-208 | short最大�?32767)→各类型 | 验证值保�?| 通过 |
| TC-6.4-209 | 负值宽化链 | byte(-1)→short→int→long | 值始终为 -1 |

### 4.2 宽化数值到联合类型�?.4.2�?
#### 4.2.1 正向测试

| 编号 | 测试�?| 测试描述 | 预期结果 |
|------|--------|----------|----------|
| TC-6.4-301 | 数值字面量推断到联合类�?| `let u: byte \| int = 256` | 推断�?int�?56 超出 byte 范围�?|
| TC-6.4-302 | 子类型匹配联合类�?| `u = i` (u: byte\|int, i: int) | 子类型匹配，无需宽化 |
| TC-6.4-303 | 宽化到联合类�?| `u = s` (u: byte\|int, s: short) | short→int 宽化到联合中�?int |
| TC-6.4-304 | instanceof验证 | `console.log(u instanceof int)` | 输出 true |
| TC-6.4-305 | byte宽化�?byte\|long | `let u: byte \| long = shortValue` | short→long 宽化 |
| TC-6.4-306 | int宽化�?int\|double | `let u: int \| double = floatValue` | float→double 宽化 |
| TC-6.4-307 | byte字面量到 byte\|int | `let u: byte | int = 256` | 推断�?byte |
| TC-6.4-308 | short值到 byte\|int | `let u: byte \| int = shortValue` | short→int 宽化 |

#### 4.2.2 负向测试

| 编号 | 测试�?| 测试描述 | 预期结果 |
|------|--------|----------|----------|
| TC-6.4-401 | 无更大类型可宽化 | `let u: byte \| short = intValue` (int 不能窄化�?byte �?short) | 编译时错�?|
| TC-6.4-402 | 联合类型中无匹配数值类�?| `let u: float \| double = intValue` 需 int→float �?int→double | int→float 宽化成功（float 更大�?|
| TC-6.4-403 | 联合类型中有多个更大数值类�?| `let u: long \| double = intValue` | 编译时错误（歧义，int 既能宽化�?long 也能�?double�?|
| TC-6.4-404 | 联合类型中无非数值类型匹�?| `let u: string \| int = shortValue` | short→int 宽化成功 |
| TC-6.4-405 | 无效类型到联�?| `let u: byte \| int = "hello"` | 编译时错�?|
| TC-6.4-406 | 窄化到联合类�?| `let u: byte \| short = longValue` | 编译时错�?|

### 4.3 枚举到数值类型转换（6.4.3�?
#### 4.3.1 正向测试

| 编号 | 测试�?| 测试描述 | 预期结果 |
|------|--------|----------|----------|
| TC-6.4-501 | 整数枚举→int | `let v: int = IntegerEnum.b` | v = 1 |
| TC-6.4-502 | 整数枚举→number | `let n: number = IntegerEnum.b` | n = 1，宽�?|
| TC-6.4-503 | 整数枚举→long | `let l: long = IntegerEnum.a` | 宽化�?long |
| TC-6.4-504 | 整数枚举→double | `let d: double = IntegerEnum.c` | 宽化�?double |
| TC-6.4-505 | double枚举→double | `let d: double = DoubleEnum.a` | d = 1.0 |
| TC-6.4-506 | double枚举→number | `let n: number = DoubleEnum.c` | 宽化 |
| TC-6.4-507 | 枚举首成员�?| `let v: int = IntegerEnum.a` | v = 0 |
| TC-6.4-508 | 枚举末成员�?| `let v: int = IntegerEnum.c` | v = 2 |
| TC-6.4-509 | 枚举到联合数值类�?| `let u: int \| long = IntegerEnum.b` | 匹配 int |

#### 4.3.2 负向测试

| 编号 | 测试�?| 测试描述 | 预期结果 |
|------|--------|----------|----------|
| TC-6.4-601 | 整数枚举→string | `let s: string = IntegerEnum.a` | 编译时错�?|
| TC-6.4-602 | 整数枚举→boolean | `let b: boolean = IntegerEnum.a` | 编译时错�?|
| TC-6.4-603 | 枚举→byte（窄化） | `let b: byte = IntegerEnum.b` (int 枚举基类型不能窄化到 byte) | 编译时错�?|
| TC-6.4-604 | double枚举→int | `let i: int = DoubleEnum.a` | 编译时错误（窄化�?|
| TC-6.4-605 | double枚举→float | `let f: float = DoubleEnum.c` | 编译时错误（窄化�?|
| TC-6.4-606 | string枚举→数�?| `let i: int = StringEnum.a` | 编译时错�?|
| TC-6.4-607 | 枚举→不兼容对象类型 | `let o: SomeClass = IntegerEnum.a` | 编译时错�?|

### 4.4 枚举�?string 类型转换�?.4.4�?
#### 4.4.1 正向测试

| 编号 | 测试�?| 测试描述 | 预期结果 |
|------|--------|----------|----------|
| TC-6.4-701 | string枚举→string | `let s: string = StringEnum.a` | s = "a" |
| TC-6.4-702 | string枚举→string联合类型 | `let u: string \| number = StringEnum.a` | u = "a" |
| TC-6.4-703 | string枚举→string不同成员 | `let s: string = StringEnum.b` | s = "b" |
| TC-6.4-704 | string枚举→string联合(纯string) | `let u: string \| null = StringEnum.c` | u = "c" |
| TC-6.4-705 | string枚举末成�?| `let s: string = StringEnum.c` | s = "c" |
| TC-6.4-706 | 多个string枚举赋�?| 多次赋值不同枚举成员到 string | 每次值正�?|

#### 4.4.2 负向测试

| 编号 | 测试�?| 测试描述 | 预期结果 |
|------|--------|----------|----------|
| TC-6.4-801 | string枚举→number | `let n: number = StringEnum.a` | 编译时错�?|
| TC-6.4-802 | string枚举→boolean | `let b: boolean = StringEnum.a` | 编译时错�?|
| TC-6.4-803 | string枚举→int | `let i: int = StringEnum.a` | 编译时错�?|
| TC-6.4-804 | string枚举→char | `let c: char = StringEnum.a` | 编译时错�?|
| TC-6.4-805 | 整数枚举→string(隐式) | `let s: string = IntegerEnum.a` | 编译时错误（基类型不�?string�?|
| TC-6.4-806 | string枚举→不含string的联�?| `let u: number \| boolean = StringEnum.a` | 编译时错�?|

---

## 5. 6.5 数值强制转换（Numeric Casting Conversions�?
### 5.1 浮点→整数转�?
#### 5.1.1 正向测试

| 编号 | 测试�?| 测试描述 | 预期结果 |
|------|--------|----------|----------|
| TC-6.5-001 | double.toInt()-正常�?| `(3.14).toInt()` | 结果�?3（向零舍入） |
| TC-6.5-002 | double.toInt()-正�?| `(9.9).toInt()` | 结果�?9 |
| TC-6.5-003 | double.toInt()-负�?| `(-3.14).toInt()` | 结果�?-3（向零舍入） |
| TC-6.5-004 | double.toInt()-负值边�?| `(-9.9).toInt()` | 结果�?-9 |
| TC-6.5-005 | double.toLong()-正常�?| `(123456.789).toLong()` | 结果�?123456 |
| TC-6.5-006 | double.toInt()-整数�?| `(5.0).toInt()` | 结果�?5 |
| TC-6.5-007 | double.toInt()-�?| `(0.0).toInt()` | 结果�?0 |
| TC-6.5-008 | double.toInt()-负零 | `(-0.0).toInt()` | 结果�?0 |
| TC-6.5-009 | float.toInt()-正常�?| `floatValue.toInt()` | 向零舍入 |
| TC-6.5-010 | float.toLong()-正常�?| `floatValue.toLong()` | 向零舍入 |

#### 5.1.2 特殊值测试（NaN/Infinity�?
| 编号 | 测试�?| 测试描述 | 预期结果 |
|------|--------|----------|----------|
| TC-6.5-101 | NaN.toInt() | `NaN.toInt()` | 结果�?0 |
| TC-6.5-102 | NaN.toLong() | `NaN.toLong()` | 结果�?0 |
| TC-6.5-103 | 正无�?toInt() | `Infinity.toInt()` | int 最大�?(2147483647) |
| TC-6.5-104 | 正无�?toLong() | `Infinity.toLong()` | long 最大�?|
| TC-6.5-105 | 负无�?toInt() | `(-Infinity).toInt()` | int 最小�?(-2147483648) |
| TC-6.5-106 | 负无�?toLong() | `(-Infinity).toLong()` | long 最小�?|
| TC-6.5-107 | 超大double.toInt() | 大于 int 范围�?double �?int | int 最大�?|
| TC-6.5-108 | 超小double.toInt() | 小于 int 范围�?double �?int | int 最小�?|
| TC-6.5-109 | 超大double.toLong() | 大于 long 范围�?double �?long | long 最大�?|
| TC-6.5-110 | 超小double.toLong() | 小于 long 范围�?double �?long | long 最小�?|
| TC-6.5-111 | float NaN.toInt() | `floatNaN.toInt()` | 结果�?0 |

### 5.2 浮点→浮点转换（double→float�?
#### 5.2.1 正向测试

| 编号 | 测试�?| 测试描述 | 预期结果 |
|------|--------|----------|----------|
| TC-6.5-201 | double→float正常�?| `(3.14).toFloat()` | IEEE 754 舍入 |
| TC-6.5-202 | double→float精确�?| `(1.0).toFloat()` | 结果�?1.0f |
| TC-6.5-203 | double NaN→float NaN | `NaN.toFloat()` | 结果�?float NaN |
| TC-6.5-204 | double正无穷→float正无�?| `Infinity.toFloat()` | 结果�?float 正无�?|
| TC-6.5-205 | double负无穷→float负无�?| `(-Infinity).toFloat()` | 结果�?float 负无�?|
| TC-6.5-206 | double→float精度损失 | 极高精度 double �?float | IEEE 754 舍入 |
| TC-6.5-207 | double→float可能为零 | 极小非零 double �?float | 可能得到 float �?|
| TC-6.5-208 | double→float可能为无�?| 极大有限 double �?float | 可能得到 float 无穷 |

### 5.3 浮点→byte/short 转换

#### 5.3.1 正向测试

| 编号 | 测试�?| 测试描述 | 预期结果 |
|------|--------|----------|----------|
| TC-6.5-301 | double→byte正常�?| `(65.7).toByte()` | 先转 int=65，再�?byte=65 |
| TC-6.5-302 | double→short正常�?| `(1000.9).toShort()` | 先转 int=1000，再�?short=1000 |
| TC-6.5-303 | double→byte负�?| `(-1.5).toByte()` | 先转 int=-1，再�?byte=-1 |
| TC-6.5-304 | double→byte NaN | `NaN.toByte()` | 先转 int=0，再�?byte=0 |
| TC-6.5-305 | double→byte正无�?| `Infinity.toByte()` | 先转 int=max_int，再截断�?8 �?|
| TC-6.5-306 | double→short NaN | `NaN.toShort()` | 先转 int=0，再�?short=0 |
| TC-6.5-307 | float→byte正常�?| `floatVal.toByte()` | 两步转换 |
| TC-6.5-308 | float→short正常�?| `floatVal.toShort()` | 两步转换 |

#### 5.3.2 边界测试

| 编号 | 测试�?| 测试描述 | 预期结果 |
|------|--------|----------|----------|
| TC-6.5-401 | double→byte溢出 | 大�?double �?byte | 截断�?8 位，可能变号 |
| TC-6.5-402 | double→short溢出 | 大�?double �?short | 截断�?16 位，可能变号 |
| TC-6.5-403 | double→byte 127.9 | `(127.9).toByte()` | 先转 int=127，再 byte=127 |
| TC-6.5-404 | double→byte 128.1 | `(128.1).toByte()` | 先转 int=128，再 byte=-128（溢出变号） |
| TC-6.5-405 | double→byte -128.9 | `(-128.9).toByte()` | 先转 int=-128，再 byte=-128 |
| TC-6.5-406 | double→byte -129.1 | `(-129.1).toByte()` | 先转 int=-129，再 byte=127（溢出变号） |

### 5.4 整数→更小整数转�?
#### 5.4.1 正向测试

| 编号 | 测试�?| 测试描述 | 预期结果 |
|------|--------|----------|----------|
| TC-6.5-501 | int→byte正常�?| `(65).toByte()` | 结果�?65 |
| TC-6.5-502 | int→short正常�?| `(1000).toShort()` | 结果�?1000 |
| TC-6.5-503 | long→int正常�?| `let value: long = 100000; value.toInt()` | 结果�?100000 |
| TC-6.5-504 | long→short正常�?| `let value: long = 100; value.toShort()` | 结果�?100 |
| TC-6.5-505 | long→byte正常�?| `let value: long = 10; value.toByte()` | 结果�?10 |
| TC-6.5-506 | int→byte 255 | `(255).toByte()` | 截断�?8 �?= -1 |
| TC-6.5-507 | int→byte 256 | `(256).toByte()` | 截断�?8 �?= 0 |
| TC-6.5-508 | int→byte 128 | `(128).toByte()` | 截断 = -128（变号） |
| TC-6.5-509 | int→byte -1 | `(-1).toByte()` | �?8 位全1 = -1 |
| TC-6.5-510 | int→short 32768 | `(32768).toShort()` | 截断 = -32768（变号） |
| TC-6.5-511 | long→int截断 | 大于 int 范围�?long �?int | 截断�?32 �?|
| TC-6.5-512 | int→byte 0 | `(0).toByte()` | 结果�?0 |
| TC-6.5-513 | int→byte 127 | `(127).toByte()` | 结果�?127 |
| TC-6.5-514 | int→byte -128 | `(-128).toByte()` | 结果�?-128 |
| TC-6.5-515 | long→int最大int | long 值恰好等�?int 最大�?| �?int 后值相�?|

#### 5.4.2 边界/符号变化测试

| 编号 | 测试�?| 测试描述 | 预期结果 |
|------|--------|----------|----------|
| TC-6.5-601 | 正值→负值（符号变化�?| `(128).toByte()` | -128（符号改变） |
| TC-6.5-602 | 负值→正值（符号变化�?| `(-129).toByte()` | 127（符号改变） |
| TC-6.5-603 | long→int溢出 | long 值为 2^32 + 5 | int 结果�?5（丢弃高位） |
| TC-6.5-604 | int→short→byte链式 | `(100000).toShort().toByte()` | 两步截断 |
| TC-6.5-605 | long→byte直接 vs 间接 | long→byte �?long→int→byte 结果对比 | 应一�?|
| TC-6.5-606 | �?值转�?| `(-1).toByte()` | -1（所有低位为1�?|
| TC-6.5-607 | int最小值→byte | `(-2147483648).toByte()` | 截断�?8 �?|
| TC-6.5-608 | int最大值→short | `(2147483647).toShort()` | 截断�?16 �?|
| TC-6.5-609 | 反复转换往�?| byte→int→byte | 值保持不�?|
| TC-6.5-610 | short→int→short往�?| short→int→short | 值保持不�?|

### 5.5 不导致运行时错误验证

#### 5.5.1 正向测试

| 编号 | 测试�?| 测试描述 | 预期结果 |
|------|--------|----------|----------|
| TC-6.5-701 | 所有强制转换不抛异�?| 遍历所有数值类型的强制转换组合 | 均不抛出运行时异�?|
| TC-6.5-702 | 极端值强制转�?| 对最�?最小值执行所有转�?| 不抛异常 |
| TC-6.5-703 | 特殊浮点值强制转�?| NaN/±Infinity 执行所有转�?| 不抛异常 |

---

## 6. 跨特�?集成测试

| 编号 | 测试�?| 测试描述 | 预期结果 |
|------|--------|----------|----------|
| TC-INT-001 | 赋�?宽化+字符串拼�?| `let l: long = intValue; "value: " + l` | 先宽化赋值，再字符串转换 |
| TC-INT-002 | 函数参数+枚举+宽化 | `function foo(l: long); foo(IntegerEnum.a)` | 枚举→int→long 双重转换 |
| TC-INT-003 | 数组+宽化+返回 | `function foo(): double[] { return [1, 2, 3] }` | int→double 宽化 |
| TC-INT-004 | 对象字面�?字符串拼�?| 对象字面量中字段值通过字符串拼接初始化 | 正确 |
| TC-INT-005 | 嵌套函数调用+多重转换 | 多层函数调用中参数经历多次隐式转�?| 每层转换正确 |
| TC-INT-006 | 枚举+字符�?联合类型 | string枚举赋值给 string\|number 联合类型 | 赋值成功，值为 string |
| TC-INT-007 | 强制转换+赋�?比较 | `let b: byte = longVal.toInt().toByte(); b > 0` | 多步转换后比�?|
| TC-INT-008 | char比较+宽化+赋�?| char �?long 比较后赋值给 boolean | char→long 比较正确 |
| TC-INT-009 | 级联字符串拼接含多种类型 | `"a" + 1 + true + null + 3.14` | 各类型依次转 string |
| TC-INT-010 | 复合字面量中枚举转换 | `let arr: int[] = [IntegerEnum.a, IntegerEnum.b]` | 枚举→int 转换 |

---

## 7. 测试统计

| 特性章�?| 正向用例�?| 负向用例�?| 边界用例�?| 合计 |
|----------|-----------|-----------|-----------|------|
| 6.1 赋值类上下�?| 45 | 28 | 0 | 73 |
| 6.2 字符串运算符上下�?| 27 | 5 | 8 | 40 |
| 6.3 数值运算符上下�?| 35 | 5 | 0 | 40 |
| 6.4 隐式转换 | 51 | 27 | 9 | 87 |
| 6.5 数值强制转�?| 42 | 0 | 18 | 60 |
| 跨特性集�?| 10 | 0 | 0 | 10 |
| **总计** | **210** | **65** | **35** | **310** |

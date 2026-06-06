# ArkTS CONTEXTS AND CONVERSIONS 测试点清�?
## 1. 说明

本文件基�?spec �?6 �?"Contexts and Conversions" 细化，输出可直接落地为自动化验证资产的测试点目录�?
分类�?
- `PASS`：应编译通过
- `FAIL`：应编译失败
- `WARN`：应编译通过但产生告�?- `RUNTIME`：应编译通过，运行期验证结果或异�?
建议目录分层�?
```text
lsl6/
  ets_cases/
    compile-pass/
    compile-fail/
    compile-warn/
    runtime/
```

元信息约定：

- `spec_ref`：对�?spec 章节�?- `diagnostic_kind`：pass / error / warning / runtime
- `assertion`：精确到编译结果、运行输出或异常类型

---

## 2. compile-pass

### 2.1 赋值类上下�?�?声明上下文（6.1�?
| Case ID | 标题 | 关键�?| spec_ref | 预期 |
|---|---|---|---|---|
| CONV_PASS_001 | 变量声明带显式类型注�?number | `let x: number = 1` | 6.1 | 编译通过 |
| CONV_PASS_002 | 常量声明带显式类�?string | `const str: string = "done"` | 6.1 | 编译通过 |
| CONV_PASS_003 | 类字段声明初始化 | `class C { f: string = "aa" }` | 6.1 | 编译通过 |
| CONV_PASS_004 | 变量声明boolean类型 | `let flag: boolean = true` | 6.1 | 编译通过 |
| CONV_PASS_005 | 变量声明char类型 | `let ch: char = c'a'` | 6.1 | 编译通过 |

### 2.2 赋值类上下�?�?赋值上下文�?.1�?
| Case ID | 标题 | 关键�?| spec_ref | 预期 |
|---|---|---|---|---|
| CONV_PASS_010 | 同类型赋�?number | `x = str.length` | 6.1 | 编译通过 |
| CONV_PASS_011 | 对象字段赋�?| `new C().f = "bb"` | 6.1 | 编译通过 |
| CONV_PASS_012 | 数组元素赋�?| `arr[0] = 10` | 6.1 | 编译通过 |

### 2.3 赋值类上下�?�?调用上下文（6.1�?
| Case ID | 标题 | 关键�?| spec_ref | 预期 |
|---|---|---|---|---|
| CONV_PASS_020 | 函数调用-实参到形参同类型 | `foo("hello")` | 6.1 | 编译通过 |
| CONV_PASS_021 | 泛型函数调用类型推断 | `foo<T1,T2>(p1,p2)` | 6.1 | 编译通过 |
| CONV_PASS_022 | 方法调用-参数匹配 | 方法参数接收宽化数�?| 6.1 | 编译通过 |
| CONV_PASS_023 | 构造函数调�?参数匹配 | `new SomeClass(intValue)` 期望 long | 6.1 | 编译通过 |

### 2.4 赋值类上下�?�?返回上下文（6.1�?
| Case ID | 标题 | 关键�?| spec_ref | 预期 |
|---|---|---|---|---|
| CONV_PASS_030 | 函数返回同类�?| `return 1` 返回 int | 6.1 | 编译通过 |
| CONV_PASS_031 | 方法返回-枚举到数�?| `return IntegerEnum.a` 返回 int | 6.1 | 编译通过 |

### 2.5 赋值类上下�?�?复合字面量上下文�?.1�?
| Case ID | 标题 | 关键�?| spec_ref | 预期 |
|---|---|---|---|---|
| CONV_PASS_040 | 数组字面�?同类型元�?| `let a: number[] = [str.length, 11]` | 6.1 | 编译通过 |
| CONV_PASS_041 | 对象字面�?字段匹配 | `let obj: I = { f1: "a", f2: 1 }` | 6.1 | 编译通过 |

### 2.6 字符串运算符上下文（6.2�?
| Case ID | 标题 | 关键�?| spec_ref | 预期 |
|---|---|---|---|---|
| CONV_PASS_050 | 整数+字符�?| `"" + 123` | 6.2 | 编译通过 |
| CONV_PASS_051 | 字符�?整数 | `"value is " + 123` | 6.2 | 编译通过 |
| CONV_PASS_052 | 整数在前+字符�?| `15 + " steps"` | 6.2 | 编译通过 |
| CONV_PASS_053 | BigInt+字符�?| `"BigInt is " + 123n` | 6.2 | 编译通过 |
| CONV_PASS_054 | null+字符�?| `"" + null` �?`"null"` | 6.2 | 编译通过 |
| CONV_PASS_055 | undefined+字符�?| `"" + undefined` �?`"undefined"` | 6.2 | 编译通过 |
| CONV_PASS_056 | boolean true+字符�?| `"" + true` | 6.2 | 编译通过 |
| CONV_PASS_057 | boolean false+字符�?| `"" + false` | 6.2 | 编译通过 |
| CONV_PASS_058 | 浮点�?字符�?| `"" + 3.14` | 6.2 | 编译通过 |
| CONV_PASS_059 | string枚举+字符�?| `"" + StringEnum.a` | 6.2 | 编译通过 |
| CONV_PASS_060 | nullish变量+字符�?| `"is " + x` x:null | 6.2 | 编译通过 |
| CONV_PASS_061 | 引用类型+字符串toString | `"" + someObject` | 6.2 | 编译通过 |
| CONV_PASS_062 | 整数枚举(非string)+字符�?| `"" + IntegerEnum.b` | 6.2 | 编译通过 |
| CONV_PASS_063 | char+字符�?| `"char is " + ch` where `ch: char = c'A'` �?char 变量 | 6.2 | 编译通过 |
| CONV_PASS_064 | long+字符�?| `"long: " + longValue` | 6.2 | 编译通过 |
| CONV_PASS_065 | byte+字符�?| `"byte: " + byteValue` | 6.2 | 编译通过 |
| CONV_PASS_066 | short+字符�?| `"short: " + shortValue` | 6.2 | 编译通过 |
| CONV_PASS_067 | float+字符�?| `"float: " + floatValue` | 6.2 | 编译通过 |
| CONV_PASS_068 | double+字符�?| `"double: " + doubleValue` | 6.2 | 编译通过 |
| CONV_PASS_069 | Infinity+字符�?| `"" + Infinity` | 6.2 | 编译通过 |
| CONV_PASS_070 | NaN+字符�?| `"" + NaN` | 6.2 | 编译通过 |

### 2.7 数值运算符上下文（6.3�?
| Case ID | 标题 | 关键�?| spec_ref | 预期 |
|---|---|---|---|---|
| CONV_PASS_080 | byte+int运算隐式宽化 | `byteVal + intVal` | 6.3 | 编译通过 |
| CONV_PASS_081 | short+long运算 | `shortVal + longVal` | 6.3 | 编译通过 |
| CONV_PASS_082 | int+double运算 | `intVal * doubleVal` | 6.3 | 编译通过 |
| CONV_PASS_083 | float+double运算 | `floatVal - doubleVal` | 6.3 | 编译通过 |
| CONV_PASS_084 | 一元负号byte | `-byteVal` | 6.3 | 编译通过 |
| CONV_PASS_085 | 幂运算int^double | `intVal ** doubleVal` | 6.3 | 编译通过 |
| CONV_PASS_086 | 移位运算 | `intVal << longVal` | 6.3 | 编译通过 |
| CONV_PASS_087 | 位运算byte\|short | `byteVal \| shortVal` | 6.3 | 编译通过 |
| CONV_PASS_088 | 枚举在数值上下文 | `IntegerEnum.a + 1` | 6.3 | 编译通过 |
| CONV_PASS_089 | byte*short提升int | `byteVal * shortVal` | 6.3 | 编译通过 |

### 2.8 关系和相等操作数数值转换（6.3.1�?
| Case ID | 标题 | 关键�?| spec_ref | 预期 |
|---|---|---|---|---|
| CONV_PASS_100 | int小于long比较 | `intValue < longValue` | 6.3.1 | 编译通过 |
| CONV_PASS_101 | long小于int比较 | `longValue < intValue` | 6.3.1 | 编译通过 |
| CONV_PASS_102 | byte小于int比较 | `byteValue < intValue` | 6.3.1 | 编译通过 |
| CONV_PASS_103 | float大于double比较 | `floatValue > doubleValue` | 6.3.1 | 编译通过 |
| CONV_PASS_104 | int等于double比较 | `intValue == doubleValue` | 6.3.1 | 编译通过 |
| CONV_PASS_105 | int不等于long比较 | `intValue != longValue` | 6.3.1 | 编译通过 |
| CONV_PASS_106 | byte小于等于short | `byteValue <= shortValue` | 6.3.1 | 编译通过 |
| CONV_PASS_107 | long大于等于float | `longValue >= floatValue` | 6.3.1 | 编译通过 |
| CONV_PASS_108 | 枚举小于int比较 | `IntegerEnum.a < intValue` | 6.3.1 | 编译通过 |
| CONV_PASS_109 | byte大于byte同类�?| `byteA > byteB` | 6.3.1 | 编译通过 |

### 2.9 char关系和相等操作数转换�?.3.2�?
| Case ID | 标题 | 关键�?| spec_ref | 预期 |
|---|---|---|---|---|
| CONV_PASS_120 | char小于byte | `c < b` �?两者转int | 6.3.2 | 编译通过 |
| CONV_PASS_121 | char小于int | `c < i` �?c转int | 6.3.2 | 编译通过 |
| CONV_PASS_122 | char小于long | `c < l` �?c转long | 6.3.2 | 编译通过 |
| CONV_PASS_123 | char小于double | `c < d` �?c转double | 6.3.2 | 编译通过 |
| CONV_PASS_124 | char等于byte | `c == b` �?两者转int | 6.3.2 | 编译通过 |
| CONV_PASS_125 | char等于int | `c == i` | 6.3.2 | 编译通过 |
| CONV_PASS_126 | char大于long | `c > l` �?c转long | 6.3.2 | 编译通过 |
| CONV_PASS_127 | char小于等于float | `c <= f` �?c转float | 6.3.2 | 编译通过 |
| CONV_PASS_128 | char与char比较 | `c1 < c2` 同类�?| 6.3.2 | 编译通过 |
| CONV_PASS_129 | char大于等于double | `c >= d` | 6.3.2 | 编译通过 |

### 2.10 宽化数值转换（6.4.1�?
| Case ID | 标题 | 关键�?| spec_ref | 预期 |
|---|---|---|---|---|
| CONV_PASS_140 | byte到short | `let s: short = byteVal` | 6.4.1 | 编译通过 |
| CONV_PASS_141 | byte到int | `let i: int = byteVal` | 6.4.1 | 编译通过 |
| CONV_PASS_142 | byte到long | `let l: long = byteVal` | 6.4.1 | 编译通过 |
| CONV_PASS_143 | byte到float | `let f: float = byteVal` | 6.4.1 | 编译通过 |
| CONV_PASS_144 | byte到double | `let d: double = byteVal` | 6.4.1 | 编译通过 |
| CONV_PASS_145 | short到int | `let i: int = shortVal` | 6.4.1 | 编译通过 |
| CONV_PASS_146 | short到long | `let l: long = shortVal` | 6.4.1 | 编译通过 |
| CONV_PASS_147 | short到float | `let f: float = shortVal` | 6.4.1 | 编译通过 |
| CONV_PASS_148 | short到double | `let d: double = shortVal` | 6.4.1 | 编译通过 |
| CONV_PASS_149 | int到long | `let l: long = intVal` | 6.4.1 | 编译通过 |
| CONV_PASS_150 | int到float | `let f: float = intVal` | 6.4.1 | 编译通过 |
| CONV_PASS_151 | int到double | `let d: double = intVal` | 6.4.1 | 编译通过 |
| CONV_PASS_152 | long到float | `let f: float = longVal` | 6.4.1 | 编译通过 |
| CONV_PASS_153 | long到double | `let d: double = longVal` | 6.4.1 | 编译通过 |
| CONV_PASS_154 | float到double | `let d: double = floatVal` | 6.4.1 | 编译通过 |
| CONV_PASS_155 | byte到double函数参数 | `foo(byteVal)` 参数�?double | 6.4.1 | 编译通过 |
| CONV_PASS_156 | int到long函数参数 | `foo(intVal)` 参数�?long | 6.4.1 | 编译通过 |

### 2.11 宽化数值到联合类型�?.4.2�?
| Case ID | 标题 | 关键�?| spec_ref | 预期 |
|---|---|---|---|---|
| CONV_PASS_160 | 数值字面量推断到联�?| `let u: byte \| int = 256` | 6.4.2 | 编译通过 |
| CONV_PASS_161 | 子类型匹配联�?| `u = i` (u: byte\|int, i: int) | 6.4.2 | 编译通过 |
| CONV_PASS_162 | short宽化到联�?| `u = s` (u: byte\|int, s: short) �?int | 6.4.2 | 编译通过 |
| CONV_PASS_163 | short widens to long arm of union | `let u: byte \| long = shortVal` | 6.4.2 | compile pass |
| CONV_PASS_164 | float widens to double arm of union | `let u: int \| double = floatVal` | 6.4.2 | compile pass |
| CONV_PASS_165 | byte字面量到联合 | `let u: byte | int = 256` | 6.4.2 | 编译通过 |

### 2.12 枚举到数值类型转换（6.4.3�?
| Case ID | 标题 | 关键�?| spec_ref | 预期 |
|---|---|---|---|---|
| CONV_PASS_170 | 整数枚举到int | `let v: int = IntegerEnum.b` | 6.4.3 | 编译通过 |
| CONV_PASS_171 | 整数枚举到number | `let n: number = IntegerEnum.b` | 6.4.3 | 编译通过 |
| CONV_PASS_172 | 整数枚举到long | `let l: long = IntegerEnum.a` | 6.4.3 | 编译通过 |
| CONV_PASS_173 | 整数枚举到double | `let d: double = IntegerEnum.c` | 6.4.3 | 编译通过 |
| CONV_PASS_174 | double枚举到double | `let d: double = DoubleEnum.a` | 6.4.3 | 编译通过 |
| CONV_PASS_175 | 枚举到联合数值类�?| `let u: int \| long = IntegerEnum.b` | 6.4.3 | 编译通过 |

### 2.13 枚举到string类型转换�?.4.4�?
| Case ID | 标题 | 关键�?| spec_ref | 预期 |
|---|---|---|---|---|
| CONV_PASS_180 | string枚举到string | `let s: string = StringEnum.a` | 6.4.4 | 编译通过 |
| CONV_PASS_181 | string枚举到string联合 | `let u: string \| number = StringEnum.a` | 6.4.4 | 编译通过 |
| CONV_PASS_182 | string枚举到string不同成员 | `let s: string = StringEnum.b` | 6.4.4 | 编译通过 |
| CONV_PASS_183 | string枚举到含string联合 | `let u: string \| null = StringEnum.c` | 6.4.4 | 编译通过 |

### 2.14 数值强制转换（6.5�?
| Case ID | 标题 | 关键�?| spec_ref | 预期 |
|---|---|---|---|---|
| CONV_PASS_190 | double.toInt正常�?| `(3.14).toInt()` | 6.5 | 编译通过 |
| CONV_PASS_191 | double.toLong正常�?| `(123456.789).toLong()` | 6.5 | 编译通过 |
| CONV_PASS_192 | double.toFloat正常�?| `(3.14).toFloat()` | 6.5 | 编译通过 |
| CONV_PASS_193 | double.toByte正常�?| `(65.7).toByte()` | 6.5 | 编译通过 |
| CONV_PASS_194 | double.toShort正常�?| `(1000.9).toShort()` | 6.5 | 编译通过 |
| CONV_PASS_195 | int.toByte正常�?| `(65).toByte()` | 6.5 | 编译通过 |
| CONV_PASS_196 | int.toShort正常�?| `(1000).toShort()` | 6.5 | 编译通过 |
| CONV_PASS_197 | long.toInt正常�?| `let value: long = 100000; value.toInt()` | 6.5 | 编译通过 |
| CONV_PASS_198 | long.toShort正常�?| `let value: long = 100; value.toShort()` | 6.5 | 编译通过 |
| CONV_PASS_199 | long.toByte正常�?| `let value: long = 10; value.toByte()` | 6.5 | 编译通过 |

---

## 3. compile-fail

### 3.1 赋值类上下�?�?类型不匹�?
| Case ID | 标题 | 关键�?| spec_ref | 预期 |
|---|---|---|---|---|
| CONV_FAIL_001 | number赋string�?| `let x: number = "hello"` | 6.1 | 编译失败 |
| CONV_FAIL_002 | string赋number�?| `let s: string = 123` | 6.1 | 编译失败 |
| CONV_FAIL_003 | 窄化int到byte | `let b: byte = intVal` | 6.1 | 编译失败 |
| CONV_FAIL_004 | 窄化long到int | `let i: int = longVal` | 6.1 | 编译失败 |
| CONV_FAIL_005 | 窄化double到float | `let f: float = doubleVal` | 6.1 | 编译失败 |
| CONV_FAIL_006 | 窄化double到int | `let i: int = 3.14` | 6.1 | 编译失败 |
| CONV_FAIL_007 | boolean到number | `let n: number = true` | 6.1 | 编译失败 |
| CONV_FAIL_008 | number到boolean | `let b: boolean = 1` | 6.1 | 编译失败 |
| CONV_FAIL_009 | 类字段类型不匹配 | `class C { f: int = "wrong" }` | 6.1 | 编译失败 |
| CONV_FAIL_010 | 赋值窄化long到int | `let i: int; i = longVal` | 6.1 | 编译失败 |
| CONV_FAIL_011 | 赋值类型不匹配string | `let x: string; x = 123` | 6.1 | 编译失败 |
| CONV_FAIL_012 | 对final变量赋�?| `const x: int = 1; x = 2` | 6.1 | 编译失败 |
| CONV_FAIL_013 | 函数参数类型不匹�?| `function foo(s: string) {}; foo(123)` | 6.1 | 编译失败 |
| CONV_FAIL_014 | 函数参数窄化 | `function foo(b: byte) {}; foo(intVal)` | 6.1 | 编译失败 |
| CONV_FAIL_015 | 函数参数数量不足 | `function foo(a: int, b: int) {}; foo(1)` | 6.1 | 编译失败 |
| CONV_FAIL_016 | 函数参数过多 | `function foo(a: int) {}; foo(1, 2)` | 6.1 | 编译失败 |
| CONV_FAIL_017 | 返回类型不匹�?| `function foo(): string { return 123 }` | 6.1 | 编译失败 |
| CONV_FAIL_018 | 返回窄化 | `function foo(): byte { return intVal }` | 6.1 | 编译失败 |
| CONV_FAIL_019 | 返回double到int | `function foo(): int { return 3.14 }` | 6.1 | 编译失败 |
| CONV_FAIL_020 | 数组字面量元素类型不匹配 | `let a: number[] = ["hello", 11]` | 6.1 | 编译失败 |
| CONV_FAIL_021 | 对象字面量字段类型不匹配 | `let obj: {f: string} = {f: 123}` | 6.1 | 编译失败 |

### 3.2 字符串运算符上下�?�?无适用转换

| Case ID | 标题 | 关键�?| spec_ref | 预期 |
|---|---|---|---|---|
| CONV_FAIL_030 | Symbol+字符�?| `"" + Symbol("s")` | 6.2 | 编译失败 |

### 3.3 数值运算符上下�?�?非数值操作数

| Case ID | 标题 | 关键�?| spec_ref | 预期 |
|---|---|---|---|---|
| CONV_FAIL_040 | string参与算术运算 | `intVal - "hello"` | 6.3 | 编译失败 |
| CONV_FAIL_041 | boolean参与算术运算 | `intVal + true` | 6.3 | 编译失败 |
| CONV_FAIL_042 | string枚举在数值上下文 | `StringEnum.a + 1` | 6.3 | 编译失败 |
| CONV_FAIL_043 | null在数值上下文 | `null + 1` | 6.3 | 编译失败 |

### 3.4 关系/相等比较 �?类型不兼�?
| Case ID | 标题 | 关键�?| spec_ref | 预期 |
|---|---|---|---|---|
| CONV_FAIL_050 | string小于int | `"hello" < 5` | 6.3.1 | 编译失败 |
| CONV_FAIL_051 | boolean大于int | `true > 1` | 6.3.1 | 编译失败 |
| CONV_FAIL_052 | string枚举小于int | `let result: int = StringEnum.a` | 6.3.1 | 编译失败 |
| CONV_FAIL_053 | null等于int | `null < 0` | 6.3.1 | 编译失败 |

### 3.5 char比较 �?类型不兼�?
| Case ID | 标题 | 关键�?| spec_ref | 预期 |
|---|---|---|---|---|
| CONV_FAIL_060 | char小于string | `c < "a"` | 6.3.2 | 编译失败 |
| CONV_FAIL_061 | char等于boolean | `c == true` | 6.3.2 | 编译失败 |
| CONV_FAIL_062 | char等于null | `c < null` | 6.3.2 | 编译失败 |
| CONV_FAIL_063 | char小于object | `c < {}` | 6.3.2 | 编译失败 |

### 3.6 宽化数值转�?�?窄化方向

| Case ID | 标题 | 关键�?| spec_ref | 预期 |
|---|---|---|---|---|
| CONV_FAIL_070 | short到byte | `let b: byte = shortVal` | 6.4.1 | 编译失败 |
| CONV_FAIL_071 | int到byte | `let b: byte = intVal` | 6.4.1 | 编译失败 |
| CONV_FAIL_072 | int到short | `let s: short = intVal` | 6.4.1 | 编译失败 |
| CONV_FAIL_073 | long到int | `let i: int = longVal` | 6.4.1 | 编译失败 |
| CONV_FAIL_074 | long到short | `let s: short = longVal` | 6.4.1 | 编译失败 |
| CONV_FAIL_075 | long到byte | `let b: byte = longVal` | 6.4.1 | 编译失败 |
| CONV_FAIL_076 | float到int | `let i: int = floatVal` | 6.4.1 | 编译失败 |
| CONV_FAIL_077 | float到long | `let l: long = floatVal` | 6.4.1 | 编译失败 |
| CONV_FAIL_078 | double到float | `let f: float = doubleVal` | 6.4.1 | 编译失败 |
| CONV_FAIL_079 | double到int | `let i: int = doubleVal` | 6.4.1 | 编译失败 |
| CONV_FAIL_080 | double到long | `let l: long = doubleVal` | 6.4.1 | 编译失败 |
| CONV_FAIL_081 | char到byte隐式 | `let b: byte = charVal` | 6.4.1 | 编译失败 |
| CONV_FAIL_082 | char到short隐式 | `let s: short = charVal` | 6.4.1 | 编译失败 |
| CONV_FAIL_083 | char到string隐式 | `let s: string = charVal` | 6.4.1 | 编译失败 |
| CONV_FAIL_084 | string到char隐式 | `let c: char = "a"` | 6.4.1 | 编译失败 |
| CONV_FAIL_085 | int到char隐式 | `let c: char = 97` | 6.4.1 | 编译失败 |

### 3.7 宽化到联合类�?�?无匹�?
| Case ID | 标题 | 关键�?| spec_ref | 预期 |
|---|---|---|---|---|
| CONV_FAIL_090 | int到byte\|short联合 | `let u: byte \| short = intVal` | 6.4.2 | 编译失败 |
| CONV_FAIL_091 | long到byte\|short联合 | `let u: byte \| short = longVal` | 6.4.2 | 编译失败 |
| CONV_FAIL_092 | string到byte\|int联合 | `let u: byte \| int = "hello"` | 6.4.2 | 编译失败 |
| CONV_FAIL_093 | 联合中多个更大类型歧�?| `let u: long \| double = intVal` | 6.4.2 | 编译失败 |

### 3.8 枚举转换 �?不兼�?
| Case ID | 标题 | 关键�?| spec_ref | 预期 |
|---|---|---|---|---|
| CONV_FAIL_100 | 整数枚举到string | `let s: string = IntegerEnum.a` | 6.4.3 | 编译失败 |
| CONV_FAIL_101 | 整数枚举到boolean | `let b: boolean = IntegerEnum.a` | 6.4.3 | 编译失败 |
| CONV_FAIL_102 | 枚举到byte窄化 | `let b: byte = IntegerEnum.b` | 6.4.3 | 编译失败 |
| CONV_FAIL_103 | double枚举到int | `let i: int = DoubleEnum.a` | 6.4.3 | 编译失败 |
| CONV_FAIL_104 | string枚举到number | `let n: number = StringEnum.a` | 6.4.4 | 编译失败 |
| CONV_FAIL_105 | string枚举到boolean | `let b: boolean = StringEnum.a` | 6.4.4 | 编译失败 |
| CONV_FAIL_106 | string枚举到int | `let i: int = StringEnum.a` | 6.4.4 | 编译失败 |
| CONV_FAIL_107 | string枚举到char | `let c: char = StringEnum.a` | 6.4.4 | 编译失败 |
| CONV_FAIL_108 | 整数枚举到char | `let c: char = IntegerEnum.a` | 6.4.3 | 编译失败 |
| CONV_FAIL_109 | string枚举到不含string联合 | `let u: number \| boolean = StringEnum.a` | 6.4.4 | 编译失败 |
| CONV_FAIL_110 | 整数枚举到string(隐式) | `let s: string = IntegerEnum.a` | 6.4.3 | 编译失败 |

---

## 4. compile-warn


Note: `compile-warn` cases are exploratory implementation-diagnostic cases. The conversion spec requires them to compile, but does not mandate warnings for these conversions.
| Case ID | 标题 | 关键�?| spec_ref | 预期 |
|---|---|---|---|---|
| CONV_WARN_001 | union numeric widening, single valid target | short -> byte\|int | 6.4.2 | compile pass; warning not mandated |
| CONV_WARN_002 | numeric cast may lose precision | `(3.14).toInt()` | 6.5 | compile pass; warning not mandated |
| CONV_WARN_003 | char comparison widening | `c < 1` char widens to int | 6.3.2 | compile pass; warning not mandated |

---

## 5. runtime

### 5.1 字符串运算符上下�?�?运行时值验�?
| Case ID | 标题 | 关键�?| spec_ref | 预期 |
|---|---|---|---|---|
| CONV_RT_001 | 整数+字符串�?| `"" + 123` | 6.2 | 输出 "123" |
| CONV_RT_002 | 字符�?整数�?| `"value is " + 123` | 6.2 | 输出 "value is 123" |
| CONV_RT_003 | 整数在前+字符串�?| `15 + " steps"` | 6.2 | 输出 "15 steps" |
| CONV_RT_004 | null+字符串�?| `"" + null` | 6.2 | 输出 "null" |
| CONV_RT_005 | undefined+字符串�?| `"" + undefined` | 6.2 | 输出 "undefined" |
| CONV_RT_006 | boolean true+字符串�?| `"" + true` | 6.2 | 输出 "true" |
| CONV_RT_007 | boolean false+字符串�?| `"" + false` | 6.2 | 输出 "false" |
| CONV_RT_008 | 浮点�?字符串�?| `"" + 3.14` | 6.2 | 输出 "3.14" |
| CONV_RT_009 | BigInt+字符串�?| `"BigInt is " + 123n` | 6.2 | 输出 "BigInt is 123" |
| CONV_RT_010 | string枚举+字符串�?| `"" + StringEnum.a` | 6.2 | 输出 "a" |
| CONV_RT_011 | nullish变量null+字符�?| `"is " + x` x=null | 6.2 | 输出 "is null" |
| CONV_RT_012 | nullish变量undefined+字符�?| `"is " + x` x=undefined | 6.2 | 输出 "is undefined" |
| CONV_RT_013 | 负整�?字符串�?| `"" + (-42)` | 6.2 | 输出 "-42" |
| CONV_RT_014 | �?字符串�?| `"" + 0` | 6.2 | 输出 "0" |
| CONV_RT_015 | 多次拼接 | `"a" + 1 + "b" + 2` | 6.2 | 输出 "a1b2" |
| CONV_RT_016 | 连续数值后字符�?| `1 + 2 + "3"` | 6.2 | 输出 "33" |
| CONV_RT_017 | Infinity+字符�?| `"" + Infinity` | 6.2 | 输出 "Infinity" |
| CONV_RT_018 | NaN+字符�?| `"" + NaN` | 6.2 | 输出 "NaN" |
| CONV_RT_019 | 引用类型toString | `"" + obj` | 6.2 | 输出 obj.toString() |
| CONV_RT_020 | 整数枚举toString | `"" + IntegerEnum.b` | 6.2 | 输出 toString() |

### 5.2 char类型 �?字符串拼接运行时验证

| Case ID | 标题 | 关键�?| spec_ref | 预期 |
|---|---|---|---|---|
| CONV_RT_021 | char+字符串�?| `"char: " + ch` where `ch: char = c'a'` | 6.2 | 输出 char 的字符形�?|
| CONV_RT_022 | char变量+字符�?| `let ch: char = c'A'; "" + ch` | 6.2 | 正确输出 |
| CONV_RT_023 | byte+字符串�?| `"byte: " + byteVal` | 6.2 | 输出 byte 十进�?|
| CONV_RT_024 | short+字符串�?| `"short: " + shortVal` | 6.2 | 输出 short 十进�?|
| CONV_RT_025 | long+字符串�?| `"long: " + longVal` | 6.2 | 输出 long 十进�?|
| CONV_RT_026 | float+字符串�?| `"float: " + floatVal` | 6.2 | 不丢失信�?|
| CONV_RT_027 | double+字符串�?| `"double: " + doubleVal` | 6.2 | 不丢失信�?|

### 5.3 数值运算符 �?运行时结果验�?
| Case ID | 标题 | 关键�?| spec_ref | 预期 |
|---|---|---|---|---|
| CONV_RT_030 | byte+int运算结果 | `byteVal + intVal` | 6.3 | 结果�?int 类型 |
| CONV_RT_031 | int+double运算结果 | `intVal * doubleVal` | 6.3 | 结果�?double |
| CONV_RT_032 | 枚举+数值运算结�?| `IntegerEnum.a + 1` | 6.3 | 结果正确 |
| CONV_RT_033 | byte*short提升结果 | `byteVal * shortVal` | 6.3 | 结果�?int |

### 5.4 关系和相等比�?�?运行时验�?
| Case ID | 标题 | 关键�?| spec_ref | 预期 |
|---|---|---|---|---|
| CONV_RT_040 | int小于long比较结果 | `intValue < longValue` | 6.3.1 | 正确布尔�?|
| CONV_RT_041 | float大于double比较结果 | `floatVal > doubleVal` | 6.3.1 | 正确布尔�?|
| CONV_RT_042 | int等于double比较结果 | `intValue == doubleValue` | 6.3.1 | 正确布尔�?|
| CONV_RT_043 | 枚举小于int比较结果 | `IntegerEnum.a < intValue` | 6.3.1 | 正确布尔�?|

### 5.5 char关系/相等比较 �?运行时验�?
| Case ID | 标题 | 关键�?| spec_ref | 预期 |
|---|---|---|---|---|
| CONV_RT_050 | char小于byte结果 | `c < b` c='a', b=97 | 6.3.2 | 正确布尔�?|
| CONV_RT_051 | char小于int结果 | `c < i` c='a', i=100 | 6.3.2 | 正确布尔�?|
| CONV_RT_052 | char小于long结果 | `c < l` c='a', l=1000 | 6.3.2 | 正确布尔�?|
| CONV_RT_053 | char小于double结果 | `c < d` c='a', d=100.0 | 6.3.2 | 正确布尔�?|
| CONV_RT_054 | char等于byte结果 | `c == b` c='a'(97), b=97 | 6.3.2 | true |
| CONV_RT_055 | char与char比较 | `c1 < c2` c1='a', c2='b' | 6.3.2 | true |
| CONV_RT_056 | char大于等于double结果 | `c >= d` c=char_max | 6.3.2 | 正确布尔�?|

### 5.6 宽化数值转�?�?运行时值保�?
| Case ID | 标题 | 关键�?| spec_ref | 预期 |
|---|---|---|---|---|
| CONV_RT_060 | byte边界127→long | byte(127) �?long | 6.4.1 | 值保�?127 |
| CONV_RT_061 | byte边界-128→double | byte(-128) �?double | 6.4.1 | 值保�?-128.0 |
| CONV_RT_062 | int最大值→long | int(2147483647) �?long | 6.4.1 | 值保�?|
| CONV_RT_063 | int最大值→float精度 | int(16777217) �?float | 6.4.1 | IEEE 754 舍入 |
| CONV_RT_064 | short最大值→double | short(32767) �?double | 6.4.1 | 精确保持 |
| CONV_RT_065 | 负值宽化链 | byte(-1)→short→int→long | 6.4.1 | 值始�?-1 |
| CONV_RT_066 | int到float大值精�?| 2^24+1 �?float | 6.4.1 | 舍入到最�?|

### 5.7 宽化到联合类�?�?运行时验�?
| Case ID | 标题 | 关键�?| spec_ref | 预期 |
|---|---|---|---|---|
| CONV_RT_070 | 字面量推断到联合instanceof | `let u: byte\|int = 256` instanceof int | 6.4.2 | true |
| CONV_RT_071 | 子类型匹配联�?| `u = i` u:byte\|int, i:int | 6.4.2 | instanceof int |
| CONV_RT_072 | short宽化到联�?| `u = s` u:byte\|int, s:short | 6.4.2 | instanceof int |

### 5.8 枚举转换 �?运行时值验�?
| Case ID | 标题 | 关键�?| spec_ref | 预期 |
|---|---|---|---|---|
| CONV_RT_080 | 整数枚举到int�?| `IntegerEnum.b` �?int | 6.4.3 | 值为 1 |
| CONV_RT_081 | 整数枚举到double�?| `IntegerEnum.b` �?double | 6.4.3 | 值为 1.0 |
| CONV_RT_082 | double枚举到double�?| `DoubleEnum.a` �?double | 6.4.3 | 值为 1.0 |
| CONV_RT_083 | string枚举到string�?| `StringEnum.a` �?string | 6.4.4 | 值为 "a" |
| CONV_RT_084 | string枚举到联合�?| `StringEnum.a` �?string\|number | 6.4.4 | 值为 "a" |

### 5.9 数值强制转�?�?运行时值验�?
| Case ID | 标题 | 关键�?| spec_ref | 预期 |
|---|---|---|---|---|
| CONV_RT_090 | double.toInt正�?| `(3.14).toInt()` | 6.5 | 3 (向零舍入) |
| CONV_RT_091 | double.toInt负�?| `(-3.14).toInt()` | 6.5 | -3 (向零舍入) |
| CONV_RT_092 | double.toInt整数�?| `(5.0).toInt()` | 6.5 | 5 |
| CONV_RT_093 | double.toLong正常 | `(123456.789).toLong()` | 6.5 | 123456 |
| CONV_RT_094 | NaN.toInt | `NaN.toInt()` | 6.5 | 0 |
| CONV_RT_095 | NaN.toLong | `NaN.toLong()` | 6.5 | 0 |
| CONV_RT_096 | 正无�?toInt | `Infinity.toInt()` | 6.5 | int最大�?|
| CONV_RT_097 | 负无�?toInt | `(-Infinity).toInt()` | 6.5 | int最小�?|
| CONV_RT_098 | 正无�?toLong | `Infinity.toLong()` | 6.5 | long最大�?|
| CONV_RT_099 | NaN.toFloat | `NaN.toFloat()` | 6.5 | float NaN |
| CONV_RT_100 | 正无�?toFloat | `Infinity.toFloat()` | 6.5 | float 正无�?|
| CONV_RT_101 | 负无�?toFloat | `(-Infinity).toFloat()` | 6.5 | float 负无�?|
| CONV_RT_102 | double.toByte正常 | `(65.7).toByte()` | 6.5 | 65 |
| CONV_RT_103 | double.toShort正常 | `(1000.9).toShort()` | 6.5 | 1000 |
| CONV_RT_104 | NaN.toByte | `NaN.toByte()` | 6.5 | 0 |
| CONV_RT_105 | NaN.toShort | `NaN.toShort()` | 6.5 | 0 |

### 5.10 整数截断 �?运行时验�?
| Case ID | 标题 | 关键�?| spec_ref | 预期 |
|---|---|---|---|---|
| CONV_RT_110 | int到byte正常 | `(65).toByte()` | 6.5 | 65 |
| CONV_RT_111 | int到byte 255 | `(255).toByte()` | 6.5 | -1 (截断) |
| CONV_RT_112 | int到byte 256 | `(256).toByte()` | 6.5 | 0 (截断) |
| CONV_RT_113 | int到byte 128 | `(128).toByte()` | 6.5 | -128 (变号) |
| CONV_RT_114 | int到byte -1 | `(-1).toByte()` | 6.5 | -1 |
| CONV_RT_115 | int到short 32768 | `(32768).toShort()` | 6.5 | -32768 (变号) |
| CONV_RT_116 | long到int截断 | 大于int范围的long转int | 6.5 | 截断�?2�?|
| CONV_RT_117 | int到byte 127 | `(127).toByte()` | 6.5 | 127 |
| CONV_RT_118 | int到byte -128 | `(-128).toByte()` | 6.5 | -128 |
| CONV_RT_119 | byte到int到byte往�?| `byte→int→byte` | 6.5 | 值不�?|
| CONV_RT_120 | short到int到short往�?| `short→int→short` | 6.5 | 值不�?|
| CONV_RT_121 | int到byte正值变�?| `(128).toByte()` | 6.5 | -128 |
| CONV_RT_122 | int到byte负值变�?| `(-129).toByte()` | 6.5 | 127 |

### 5.11 跨特性集成运行时

| Case ID | 标题 | 关键�?| spec_ref | 预期 |
|---|---|---|---|---|
| CONV_RT_130 | 赋�?宽化+字符�?| `let l: long = intVal; "val: " + l` | 综合 | 正确输出 |
| CONV_RT_131 | 枚举+字符�?联合 | string枚举赋给 string\|number | 综合 | 值为 string |
| CONV_RT_132 | 强制转换+比较 | `longVal.toInt().toByte() > 0` | 综合 | 正确布尔�?|
| CONV_RT_133 | 数组+宽化+返回 | `function f(): double[] { return [1,2,3] }` | 综合 | 元素均为 double |
| CONV_RT_134 | char比较+赋�?| `c < longVal` 结果�?boolean | 综合 | 正确布尔�?|

---

## 6. 推荐优先�?
### P0

- CONV_FAIL_001 �?number赋string（最基本的类型安全检查）
- CONV_FAIL_003 �?窄化int到byte
- CONV_FAIL_006 �?double到int隐式
- CONV_PASS_140 �?byte到short（宽化基础链）
- CONV_PASS_149 �?int到long
- CONV_PASS_154 �?float到double
- CONV_RT_001 �?整数+字符�?- CONV_RT_004 �?null+字符�?- CONV_RT_090 �?double.toInt
- CONV_RT_094 �?NaN.toInt
- CONV_RT_096 �?正无�?toInt
- CONV_RT_111 �?int到byte截断
- CONV_PASS_120 �?char小于byte
- CONV_RT_050 �?char小于byte运行�?- CONV_PASS_170 �?整数枚举到int

### P1

- CONV_PASS_050 �?CONV_PASS_070 �?字符串运算符全面覆盖
- CONV_PASS_080 �?CONV_PASS_089 �?数值运算符上下�?- CONV_PASS_100 �?CONV_PASS_109 �?关系/相等数值转�?- CONV_PASS_120 �?CONV_PASS_129 �?char关系/相等转换
- CONV_PASS_160 �?CONV_PASS_165 �?宽化到联合类�?- CONV_PASS_180 �?CONV_PASS_183 �?枚举到string
- CONV_FAIL_070 �?CONV_FAIL_085 �?窄化方向全面禁止
- CONV_FAIL_090 �?CONV_FAIL_093 �?联合类型宽化失败
- CONV_RT_060 �?CONV_RT_072 �?宽化值保�?联合类型验证
- CONV_RT_102 �?CONV_RT_122 �?强制转换边界
- CONV_RT_021 �?CONV_RT_027 �?char及各类型字符串拼�?
### P2

- CONV_WARN_001 to CONV_WARN_003 - exploratory implementation-diagnostic cases; warnings not mandated by spec
- CONV_RT_130 �?CONV_RT_134 �?跨特性集�?- char到各类型的字符串拼接边界值（Unicode字符等）
- 浮点精度边界（float→double往返等�?
---

## 7. 测试统计

| 分类 | 数量 |
|---|---|
| compile-pass | 68 |
| compile-fail | 63 |
| compile-warn | 3 |
| runtime | 61 |
| **总计** | **195** |

## 8. 建议用例命名

```text
compile-pass/CONV_PASS_001_variable_decl_number.ets
compile-pass/CONV_PASS_050_int_plus_string.ets
compile-pass/CONV_PASS_120_char_less_than_byte.ets
compile-fail/CONV_FAIL_001_number_assign_string.ets
compile-fail/CONV_FAIL_081_char_to_byte_implicit.ets
compile-warn/CONV_WARN_001_union_widening_single_target.ets
runtime/CONV_RT_001_int_concat_string.ets
runtime/CONV_RT_050_char_less_than_byte_runtime.ets
runtime/CONV_RT_090_double_to_int_positive.ets
```

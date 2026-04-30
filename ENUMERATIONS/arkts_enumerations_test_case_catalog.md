# ArkTS ENUMERATIONS 测试点清单

## 1. 说明

本文件在脑图基础上继续细化，输出可直接落地为自动化验证资产的测试点目录。

分类：

- `PASS`：应编译通过
- `FAIL`：应编译失败
- `WARN`：应编译通过但产生告警
- `RUNTIME`：应编译通过，运行期验证结果或异常

建议目录分层：

```text
ENUMERATIONS/
  compile-pass/
  compile-fail/
  compile-warn/
  runtime/
```

---

## 2. compile-pass

| Case ID | 标题 | 关键点 | 预期 |
|---|---|---|---|
| ENUM_PASS_001 | 基本枚举声明 | `enum E { A, B, C }` | 编译通过 |
| ENUM_PASS_002 | 尾逗号成员列表 | `enum E { A, B, }` | 编译通过 |
| ENUM_PASS_003 | 空枚举 | `enum Empty {}` | 编译通过 |
| ENUM_PASS_004 | 成员值重复允许 | `enum E { A = 1, B = 1 }` | 编译通过 |
| ENUM_PASS_005 | 初始化器内省略限定 | `Default = Red` | 编译通过 |
| ENUM_PASS_006 | 外部访问成员需限定名 | `Color.Red` | 编译通过 |
| ENUM_PASS_007 | 缺省初始化推断 int | `enum E { A, B }` | 编译通过 |
| ENUM_PASS_008 | 部分显式初始化仍推断 int | `enum E { A = 5, B }` | 编译通过 |
| ENUM_PASS_009 | 全显式数值初始化推断 int | `enum E { A = 1, B = 2 }` | 编译通过 |
| ENUM_PASS_010 | 全显式字符串初始化推断 string | `enum E { A = "a", B = "b" }` | 编译通过 |
| ENUM_PASS_011 | 显式 byte 基类型 | `enum E: byte { A = 0, B = 1 }` | 编译通过 |
| ENUM_PASS_012 | 显式 short 基类型 | `enum E: short { A = 0, B = 1 }` | 编译通过 |
| ENUM_PASS_013 | 显式 int 基类型 | `enum E: int { A = 0, B = 1 }` | 编译通过 |
| ENUM_PASS_014 | 显式 long 基类型 | `enum E: long { A = 0, B = 1 }` | 编译通过 |
| ENUM_PASS_015 | 显式 float 基类型 | `enum E: float { A = 1.0f, B = 2.0f }` | 编译通过 |
| ENUM_PASS_016 | 显式 double 基类型 | `enum E: double { A = 1.0, B = 2.5 }` | 编译通过 |
| ENUM_PASS_017 | 显式 string 基类型 | `enum E: string { A = "a", B = "b" }` | 编译通过 |
| ENUM_PASS_018 | 全缺省成员值递增 | `A=0,B=1,C=2` | 编译通过 |
| ENUM_PASS_019 | 显式值后缺省成员加一 | `A=10,B,C` | 编译通过 |
| ENUM_PASS_020 | 中间显式值重置递增链 | `A,B=100,C,D=7,F` | 编译通过 |
| ENUM_PASS_021 | 常量表达式初始化器 | `A = 1 + 2` | 编译通过 |
| ENUM_PASS_022 | 数值枚举赋值给 int | `let i: int = E.B` | 编译通过 |
| ENUM_PASS_023 | 数值枚举赋值给更大数值类型 | `let d: double = E.B` | 编译通过 |
| ENUM_PASS_024 | 数值枚举赋值给联合类型 | `let u: int | string = E.A` | 编译通过 |
| ENUM_PASS_025 | string 枚举赋值给 string | `let s: string = E.A` | 编译通过 |
| ENUM_PASS_026 | string 枚举赋值给联合类型 | `let u: string | number = E.A` | 编译通过 |
| ENUM_PASS_027 | 数值上下文运算 | `E.A + 1` | 编译通过 |
| ENUM_PASS_028 | 同一数值枚举关系比较 | `E.A < E.B` | 编译通过 |
| ENUM_PASS_029 | 同一字符串枚举关系比较 | `E.A < E.B` | 编译通过 |
| ENUM_PASS_030 | 同一枚举相等比较 | `E.A == E.B` | 编译通过 |
| ENUM_PASS_031 | 导出枚举跨模块访问 | `Color.Red` | 编译通过 |

---

## 3. compile-fail

| Case ID | 标题 | 关键点 | 预期 |
|---|---|---|---|
| ENUM_FAIL_001 | const enum 禁止 | `const enum E { A, B }` | 编译失败 |
| ENUM_FAIL_002 | 成员名重复 | `enum E { A = 1, A = 2 }` | 编译失败 |
| ENUM_FAIL_003 | 缺省成员与字符串初始化混用 | `enum E { A, B = "x" }` | 编译失败 |
| ENUM_FAIL_004 | 数值与字符串混合推断失败 | `enum E { A = 1, B = "x" }` | 编译失败 |
| ENUM_FAIL_005 | 非法显式基类型 boolean | `enum E: boolean { A = true }` | 编译失败 |
| ENUM_FAIL_006 | 非法显式基类型 Object | `enum E: Object { A = new Object() }` | 编译失败 |
| ENUM_FAIL_007 | 非法显式基类型为用户类型 | `enum E: T { A }` | 编译失败 |
| ENUM_FAIL_008 | 初始化器不可赋值到显式 long | `enum E: long { A = 1, B = "x" }` | 编译失败 |
| ENUM_FAIL_009 | 初始化器不可赋值到显式 string | `enum E: string { A = "a", B = 1 }` | 编译失败 |
| ENUM_FAIL_010 | string 基类型缺省初始化 | `enum E: string { A, B }` | 编译失败 |
| ENUM_FAIL_011 | double 基类型缺省初始化 | `enum E: double { A, B }` | 编译失败 |
| ENUM_FAIL_012 | 非常量初始化器后缺省成员 | `B = foo(), C` | 编译失败 |
| ENUM_FAIL_013 | 外部使用未限定成员名 | `let c: Color = Red` | 编译失败 |
| ENUM_FAIL_014 | 不同枚举做关系比较 | `E1.A < E2.B` | 编译失败 |
| ENUM_FAIL_015 | 非整数基类型部分缺省初始化 | `enum E: float { A = 1.0f, B }` | 编译失败 |

---

## 4. compile-warn

| Case ID | 标题 | 关键点 | 预期 |
|---|---|---|---|
| ENUM_WARN_001 | 不同枚举类型相等比较 | `E1.A == E2.B` | 编译通过并告警 |
| ENUM_WARN_002 | 同成员恒真比较 | `E.A == E.A` | 编译通过并告警 |
| ENUM_WARN_003 | 同成员恒假不等比较 | `E.A != E.A` | 编译通过并告警 |

说明：

- `WARN_002` / `WARN_003` 是否在具体编译器实现中对枚举成员字面值折叠触发告警，需要实测确认。
- 若实现未发告警，但规范上的恒真/恒假表达式告警规则仍应记录为候选一致性检查点。

---

## 5. runtime

| Case ID | 标题 | 关键点 | 预期 |
|---|---|---|---|
| ENUM_RT_001 | 全缺省成员值 | `A=0,B=1,C=2` | 运行结果正确 |
| ENUM_RT_002 | 显式值后的缺省补值 | `A=10,B,C` | `B=11,C=12` |
| ENUM_RT_003 | 中间显式值后补值 | `A,B=100,C,D=7,F` | `A=0,C=101,F=8` |
| ENUM_RT_004 | 数值枚举转 int | `let i: int = E.B` | 值正确 |
| ENUM_RT_005 | 数值枚举转 double | `let d: double = E.B` | 值正确 |
| ENUM_RT_006 | string 枚举转 string | `let s: string = E.A` | 值正确 |
| ENUM_RT_007 | 数值上下文运算 | `E.A + 1` | 结果正确 |
| ENUM_RT_008 | 同枚举关系比较 | `E.A < E.B` | 结果正确 |
| ENUM_RT_009 | 同枚举相等比较 | `E.A == E.A` | 结果正确 |
| ENUM_RT_010 | values 返回顺序 | `Color.values()` | 与声明顺序一致 |
| ENUM_RT_011 | getValueOf 命中 | `Color.getValueOf("Red")` | 返回 `Color.Red` |
| ENUM_RT_012 | getValueOf 未命中 | `Color.getValueOf("Blue")` | 运行时异常 |
| ENUM_RT_013 | fromValue 命中 | `Color.fromValue(5)` | 返回目标成员 |
| ENUM_RT_014 | fromValue 未命中 | `Color.fromValue(6)` | 运行时异常 |
| ENUM_RT_015 | toString 数值枚举 | `Color.Green.toString()` | 返回成员值字符串 |
| ENUM_RT_016 | valueOf 数值枚举 | `Color.Green.valueOf()` | 返回底层数值 |
| ENUM_RT_017 | getName | `Color.Green.getName()` | 返回成员名 |
| ENUM_RT_018 | 反向索引 | `Color[Color.Green]` | 返回成员名 |
| ENUM_RT_019 | 重复值时 fromValue 取最后声明成员 | `E.fromValue(1)` | 返回最后成员 |
| ENUM_RT_020 | 重复值时反向索引取最后声明成员 | `E[E.fromValue(1)]` | 返回最后成员名 |
| ENUM_RT_021 | string 枚举 toString | `State.Ready.toString()` | 与 `valueOf().toString()` 一致 |

---

## 6. 推荐优先级

### P0

- `ENUM_FAIL_001`
- `ENUM_FAIL_002`
- `ENUM_FAIL_003`
- `ENUM_FAIL_010`
- `ENUM_FAIL_012`
- `ENUM_PASS_007`
- `ENUM_PASS_017`
- `ENUM_RT_010`
- `ENUM_RT_011`
- `ENUM_RT_013`
- `ENUM_RT_019`

### P1

- `ENUM_PASS_011` 到 `ENUM_PASS_016`
- `ENUM_PASS_027` 到 `ENUM_PASS_030`
- `ENUM_FAIL_004` 到 `ENUM_FAIL_009`
- `ENUM_RT_001` 到 `ENUM_RT_009`
- `ENUM_RT_014` 到 `ENUM_RT_021`

### P2

- `ENUM_WARN_001`
- `ENUM_WARN_002`
- `ENUM_WARN_003`
- 导出 / 跨模块组合场景

---

## 7. 建议用例命名

```text
enum_pass_basic_declaration.ets
enum_pass_string_base_type.ets
enum_fail_const_enum.ets
enum_fail_nonconstant_initializer_followed_by_implicit_member.ets
enum_warn_cross_enum_equality.ets
enum_runtime_values_order.ets
enum_runtime_from_value_duplicate_last_wins.ets
```

---

## 8. 后续拆分建议

若继续转为自动化验证资产，建议补三类元信息：

- `spec_ref`
  - 例如：`Enumerations / Enumeration Base Type / Enumeration Methods`
- `diagnostic_kind`
  - `pass` / `error` / `warning` / `runtime`
- `assertion`
  - 精确到编译结果、运行输出或异常类型


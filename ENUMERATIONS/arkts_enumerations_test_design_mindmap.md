# ArkTS 静态规范 ENUMERATIONS 章节测试设计脑图

## 1. 设计范围

本脑图基于 ArkTS 静态规范中与 `enum` 直接相关的规则设计，覆盖：

- `spec/enums.md`
- `spec/conversions.md`
- `spec/expressions.md`

覆盖重点：

- 枚举声明语法与合法性
- 基类型推断与显式基类型
- 枚举成员初始化规则
- 成员访问、导出与限定名要求
- 枚举到数值 / 字符串的隐式转换
- 枚举关系运算与相等运算
- 枚举类型内建方法与运行时行为
- 编译期错误、编译期告警、运行时异常

---

## 2. 测试目标

- 验证 ArkTS `enum` 的语法、静态语义、运行时行为是否与规范一致。
- 验证编译器在合法、非法、边界、歧义场景下的诊断是否正确。
- 验证 `enum` 与表达式、转换、导出机制之间的交互规则。
- 为后续 XTS / 编译测试 / 语义回归测试提供完整测试分解。

---

## 3. 脑图主干

```mermaid
flowchart LR
  A["ArkTS Enum 测试设计"]
  A --> B["1. 声明语法"]
  B --> C["2. 成员访问"]
  C --> D["3. 基类型"]
  D --> E["4. 成员初始化"]
  E --> F["5. 隐式转换"]
  F --> G["6. 表达式运算"]
  G --> H["7. 枚举方法"]
  H --> I["8. 异常与诊断"]
  I --> J["9. 边界与回归"]

  B --> B1["基本枚举"]
  B --> B2["空枚举"]
  B --> B3["const enum 报错"]
  B --> B4["成员重名报错"]
  B --> B5["成员值重复允许"]

  C --> C1["外部访问必须类型限定"]
  C --> C2["初始化器内可省略限定"]
  C --> C3["导出成员连带导出"]

  D --> D1["推断为 int"]
  D --> D2["推断为 string"]
  D --> D3["推断失败"]
  D --> D4["显式数值基类型"]
  D --> D5["显式 string 基类型"]
  D --> D6["非法显式基类型"]

  E --> E1["全省略自增"]
  E --> E2["部分显式"]
  E --> E3["首成员缺省为 0"]
  E --> E4["前一常量加 1"]
  E --> E5["非常量后续必须显式"]
  E --> E6["非整数基类型不得省略"]

  F --> F1["到数值类型"]
  F --> F2["到 string"]
  F --> F3["到联合类型"]
  F --> F4["字符串上下文"]
  F --> F5["数值上下文"]

  G --> G1["同枚举关系比较"]
  G --> G2["同枚举相等比较"]
  G --> G3["不同枚举关系比较报错"]
  G --> G4["不同枚举相等比较告警"]

  H --> H1["values"]
  H --> H2["getValueOf"]
  H --> H3["fromValue"]
  H --> H4["toString"]
  H --> H5["valueOf"]
  H --> H6["getName"]
  H --> H7["反向索引"]

  I --> I1["编译错误"]
  I --> I2["编译告警"]
  I --> I3["运行时异常"]

  J --> J1["重复值最后成员优先"]
  J --> J2["浮点基类型"]
  J --> J3["long/byte 等整数基类型"]
  J --> J4["常量表达式与非常量表达式"]
```

---

## 4. 详细测试分解

### 4.1 枚举声明语法

#### 4.1.1 基本合法声明

- 测试点
  - `enum E { A, B, C }`
  - `enum E { A = 1, B = 2 }`
  - `enum E { A, B, }`
- 关注点
  - 支持 `enum identifier { ... }`
  - 成员列表允许尾逗号
- 预期
  - 编译通过

#### 4.1.2 空枚举

- 测试点
  - `enum Empty {}`
- 关注点
  - 规范明确空枚举为兼容性角落场景
- 预期
  - 编译通过

#### 4.1.3 `const enum`

- 测试点
  - `const enum E { A, B }`
- 关注点
  - 当前规范对 `const enum` 仍为临时禁用
- 预期
  - 编译报错

#### 4.1.4 成员名唯一性

- 测试点
  - `enum E { A = 1, A = 2 }`
  - `enum E { A, B, C, B }`
- 关注点
  - 成员名必须唯一
- 预期
  - 编译报错

#### 4.1.5 成员值重复

- 测试点
  - `enum E { A = 1, B = 1, C = 1 }`
- 关注点
  - 值重复允许
- 预期
  - 编译通过

---

### 4.2 成员访问与限定名

#### 4.2.1 外部访问必须限定

- 测试点
  - `let c: Color = Color.Red`
  - `let c: Color = Red`
- 关注点
  - 枚举成员在普通使用位置必须通过 `EnumName.Member` 访问
- 预期
  - `Color.Red` 编译通过
  - `Red` 编译报错

#### 4.2.2 初始化器中可省略限定

- 测试点
```ts
enum Color {
  Red,
  Green,
  Blue,
  Default = Red
}
```
- 关注点
  - 枚举成员初始化器内部可省略类型限定
- 预期
  - 编译通过

#### 4.2.3 导出行为

- 测试点
  - `export enum Color { Red, Green }`
  - 跨模块使用 `Color.Red`
- 关注点
  - 枚举类型导出时，成员以带限定名形式被导出
- 预期
  - `Color.Red` 可被导入模块访问
  - 裸 `Red` 不可直接导入为独立符号

---

### 4.3 枚举基类型推断

#### 4.3.1 全部缺省初始化时推断为 `int`

- 测试点
  - `enum E { A, B, C }`
- 关注点
  - 至少一个成员无初始化器时，推断基类型为 `int`
- 预期
  - 编译通过
  - 可赋值给 `int` / 更大数值类型

#### 4.3.2 部分缺省、其余可赋值到 `int`

- 测试点
  - `enum E { A = 5, B, C = 7 }`
- 关注点
  - 仍推断为 `int`
- 预期
  - 编译通过

#### 4.3.3 全部初始化器均可赋值到 `int`

- 测试点
  - `enum E { A = 1, B = 2, C = 3 }`
- 关注点
  - 推断为 `int`
- 预期
  - 编译通过

#### 4.3.4 全部初始化器均可赋值到 `string`

- 测试点
  - `enum E { A = "a", B = "b" }`
- 关注点
  - 推断为 `string`
- 预期
  - 编译通过

#### 4.3.5 推断失败：缺省成员 + 字符串初始化混用

- 测试点
  - `enum E { A, B = "x" }`
- 关注点
  - 存在缺省成员时基类型倾向 `int`，字符串值不可赋给 `int`
- 预期
  - 编译报错

#### 4.3.6 推断失败：数值与字符串混用

- 测试点
  - `enum E { A = 1, B = "x" }`
- 关注点
  - 无法统一推断基类型
- 预期
  - 编译报错

#### 4.3.7 推断边界：常量表达式参与推断

- 测试点
```ts
enum E {
  A = 1 + 2,
  B = 10 - 3
}
```
- 关注点
  - 常量表达式可作为合法初始化器参与基类型推断
- 预期
  - 编译通过

---

### 4.4 显式基类型

#### 4.4.1 显式整数基类型

- 测试点
  - `enum E: byte { A = 0, B = 1 }`
  - `enum E: short { A = 1, B = 2 }`
  - `enum E: int { A = 1, B = 2 }`
  - `enum E: long { A = 1, B = 2 }`
- 关注点
  - 各整数类型均可作为显式基类型
- 预期
  - 编译通过

#### 4.4.2 显式浮点基类型

- 测试点
  - `enum E: float { A = 1.0f, B = 2 }`
  - `enum E: double { A = 0.0, B = 3.14159 }`
- 关注点
  - 浮点数值类型允许作为显式基类型
- 预期
  - 编译通过

#### 4.4.3 显式 `string` 基类型

- 测试点
  - `enum E: string { A = "a", B = "b" }`
- 关注点
  - `string` 允许作为显式基类型
- 预期
  - 编译通过

#### 4.4.4 非法显式基类型

- 测试点
  - `enum E: boolean { A = true }`
  - `enum E: Object { A = new Object() }`
  - `enum E: Color { A = Color.Red }`
- 关注点
  - 仅允许数值类型或 `string`
- 预期
  - 编译报错

#### 4.4.5 初始化器不可赋给显式基类型

- 测试点
  - `enum E: long { A = 1, B = "x" }`
  - `enum E: string { A = "a", B = 1 }`
- 关注点
  - 初始化器类型必须可赋值到显式基类型
- 预期
  - 编译报错

#### 4.4.6 非整数显式基类型下不可省略初始化

- 测试点
  - `enum E: string { A, B }`
  - `enum E: double { A, B }`
- 关注点
  - 只有整数基类型才允许缺省初始化
- 预期
  - 编译报错

---

### 4.5 成员初始化规则

#### 4.5.1 全部缺省初始化

- 测试点
```ts
enum E { A, B, C }
```
- 校验
  - `A == 0`
  - `B == 1`
  - `C == 2`
- 预期
  - 编译通过
  - 运行结果符合递增规则

#### 4.5.2 首成员缺省值为 0

- 测试点
```ts
enum E { A, B = 5, C }
```
- 校验
  - `A == 0`
  - `B == 5`
  - `C == 6`
- 预期
  - 编译通过

#### 4.5.3 后续缺省值取前一常量值加 1

- 测试点
```ts
enum E { A = 10, B, C }
```
- 校验
  - `A == 10`
  - `B == 11`
  - `C == 12`
- 预期
  - 编译通过

#### 4.5.4 中间显式赋值改变后续推导基线

- 测试点
```ts
enum E { A, B = 100, C, D = 7, F }
```
- 校验
  - `A == 0`
  - `B == 100`
  - `C == 101`
  - `D == 7`
  - `F == 8`
- 预期
  - 编译通过

#### 4.5.5 非常量初始化器后续必须全部显式

- 测试点
```ts
function foo(): int { return 1 }
enum E {
  A,
  B = foo(),
  C
}
```
- 关注点
  - `B` 的初始化器不是常量表达式
  - 其后成员不可再走自动补值
- 预期
  - `C` 编译报错

#### 4.5.6 非常量初始化器后续显式赋值合法

- 测试点
```ts
function foo(): int { return 1 }
enum E {
  A,
  B = foo(),
  C = 3
}
```
- 预期
  - 编译通过

#### 4.5.7 `string` 基类型必须全显式

- 测试点
```ts
enum E {
  A = "x",
  B
}
```
- 预期
  - 编译报错

---

### 4.6 枚举到数值 / 字符串的隐式转换

#### 4.6.1 数值基类型枚举赋值给同等或更大数值类型

- 测试点
```ts
enum E { A, B, C }
let i: int = E.B
let l: long = E.B
let d: double = E.B
```
- 关注点
  - 数值基类型枚举可隐式转换到等于或大于基类型的数值类型
- 预期
  - 编译通过

#### 4.6.2 数值基类型枚举赋值到联合类型

- 测试点
```ts
enum E { A, B, C }
let u: int | string = E.A
```
- 关注点
  - 允许按基类型参与联合类型转换
- 预期
  - 编译通过

#### 4.6.3 `string` 基类型枚举赋值给 `string`

- 测试点
```ts
enum E: string { A = "a", B = "b" }
let s: string = E.A
```
- 预期
  - 编译通过

#### 4.6.4 `string` 基类型枚举赋值给含 `string` 的联合类型

- 测试点
```ts
enum E: string { A = "a", B = "b" }
let u: string | number = E.A
```
- 预期
  - 编译通过

#### 4.6.5 数值上下文中的枚举

- 测试点
```ts
enum E { A, B, C }
let x: number = E.A + 1
let y: int = E.B * 2
```
- 关注点
  - 数值基类型枚举在 numeric context 中按其基类型参与运算
- 预期
  - 编译通过

#### 4.6.6 字符串拼接上下文中的枚举

- 测试点
```ts
enum N { A, B }
enum S: string { A = "a", B = "b" }
let s1 = "" + N.A
let s2 = "" + S.A
```
- 关注点
  - `string` 基类型枚举直接转成员值
  - 非 `string` 基类型枚举走 `toString()`
- 预期
  - 均编译通过
  - `s1` 得到 `"0"` 或对应 `toString` 结果
  - `s2` 得到 `"a"`

---

### 4.7 关系运算与相等运算

#### 4.7.1 同一数值枚举类型的关系比较

- 测试点
```ts
enum E { A, B, C }
let r1 = E.A < E.B
let r2 = E.C >= E.B
```
- 关注点
  - 同一枚举类型可做关系运算
  - 数值基类型按数值关系比较
- 预期
  - 编译通过
  - 结果为 `true`

#### 4.7.2 同一字符串枚举类型的关系比较

- 测试点
```ts
enum E: string { A = "aa", B = "bb" }
let r = E.A < E.B
```
- 关注点
  - 字符串基类型枚举按字典序比较
- 预期
  - 编译通过

#### 4.7.3 不同枚举类型间关系比较

- 测试点
```ts
enum E1 { A, B }
enum E2 { C, D }
let r = E1.A < E2.C
```
- 关注点
  - 关系运算要求两个操作数必须是同一枚举类型
- 预期
  - 编译报错

#### 4.7.4 同一枚举类型相等比较

- 测试点
```ts
enum E { A, B }
let r1 = E.A == E.A
let r2 = E.A != E.B
```
- 预期
  - 编译通过
  - 结果符合成员底层值相等语义

#### 4.7.5 不同枚举类型相等比较

- 测试点
```ts
enum E1 { A, B }
enum E2 { C, D }
let r = E1.A == E2.C
```
- 关注点
  - 规范给出编译期告警，视为大概率非故意代码
- 预期
  - 编译通过并产生告警

#### 4.7.6 重复值成员的相等比较

- 测试点
```ts
enum E { A = 1, B = 1 }
let r = E.A == E.B
```
- 关注点
  - 相等性基于数值 / 字符串值
- 预期
  - 编译通过
  - 运行结果为 `true`

---

### 4.8 枚举方法与反向索引

#### 4.8.1 `values()`

- 测试点
```ts
enum Color { Red, Green, Blue = 5 }
let values = Color.values()
```
- 校验
  - 返回数组顺序与声明顺序一致
  - `values[0] == Color.Red`
- 预期
  - 编译通过
  - 运行结果正确

#### 4.8.2 `getValueOf(name: string)`

- 测试点
```ts
enum Color { Red, Green }
let c = Color.getValueOf("Red")
```
- 预期
  - 编译通过
  - 返回 `Color.Red`

#### 4.8.3 `getValueOf` 名称不存在

- 测试点
```ts
enum Color { Red, Green }
Color.getValueOf("Blue")
```
- 关注点
  - 不存在名称时抛异常
- 预期
  - 运行时异常

#### 4.8.4 `fromValue(value: T)`

- 测试点
```ts
enum Color { Red, Green, Blue = 5 }
let c = Color.fromValue(5)
```
- 预期
  - 编译通过
  - 返回 `Color.Blue`

#### 4.8.5 `fromValue` 值不存在

- 测试点
```ts
enum Color { Red, Green, Blue = 5 }
Color.fromValue(6)
```
- 关注点
  - 未命中成员值时抛运行时异常
- 预期
  - 运行时异常

#### 4.8.6 `toString()`

- 测试点
```ts
enum Color { Red, Green = 10, Blue }
let c: Color = Color.Green
let s = c.toString()
```
- 关注点
  - 返回成员值的字符串形式
- 预期
  - `s == "10"`

#### 4.8.7 `valueOf()`

- 测试点
```ts
enum Color { Red, Green = 10, Blue }
let c: Color = Color.Green
let v = c.valueOf()
```
- 关注点
  - 返回底层数值或字符串值
- 预期
  - `v == 10`

#### 4.8.8 `getName()`

- 测试点
```ts
enum Color { Red, Green = 10, Blue }
let c: Color = Color.Green
let name = c.getName()
```
- 预期
  - `name == "Green"`

#### 4.8.9 反向索引 `Enum[value]`

- 测试点
```ts
enum Color { Red, Green = 10, Blue }
let c: Color = Color.Green
let name = Color[c]
```
- 预期
  - `name == "Green"`

#### 4.8.10 重复值下反向索引最后成员优先

- 测试点
```ts
enum E { One = 1, one = 1, oNe = 1 }
let n1 = E[E.fromValue(1)]
let n2 = E.fromValue(1).getName()
```
- 关注点
  - 同值成员冲突时，以文本上最后声明成员为准
- 预期
  - `n1 == "oNe"`
  - `n2 == "oNe"`

---

### 4.9 编译错误、告警、运行时异常分类

#### 4.9.1 编译错误类

- `const enum`
- 成员重名
- 推断基类型失败
- 显式基类型不是数值或 `string`
- 初始化器不可赋值到显式基类型
- 非整数基类型缺省初始化
- 非常量初始化器后续成员仍缺省
- 不同枚举类型做关系比较
- 外部位置直接使用未限定成员名

#### 4.9.2 编译告警类

- 不同枚举类型做相等比较
- 明显恒真 / 恒假的枚举比较表达式

#### 4.9.3 运行时异常类

- `Enum.getValueOf("NotExist")`
- `Enum.fromValue(notFoundValue)`

---

### 4.10 边界与回归场景

#### 4.10.1 整数基类型全覆盖

- `byte`
- `short`
- `int`
- `long`

关注点：

- 缺省初始化在所有整数基类型上均应成立
- 递增逻辑与 assignability 一致

#### 4.10.2 浮点基类型回归

- `float`
- `double`

关注点：

- 只能显式初始化
- 可参与显式基类型建模
- 数值上下文与赋值行为符合规范

#### 4.10.3 `string` 基类型回归

关注点：

- 必须显式初始化
- `toString()` 与 `valueOf().toString()` 一致
- 字符串拼接场景应得到成员底层字符串值

#### 4.10.4 常量表达式 / 非常量表达式分界

测试点：

- `A = 1 + 2`
- `A = 1 << 2`
- `A = foo()`

关注点：

- 常量表达式允许参与自动补值链
- 非常量表达式打断自动补值链

#### 4.10.5 重复值与 API 行为一致性

关注点：

- `==` 基于值
- `fromValue()` 返回最后定义成员
- `getName()` 与反向索引结果一致

---

## 5. 建议的测试用例分层

### 5.1 编译成功类

- 语法合法
- 基类型推断正确
- 显式基类型正确
- 成员自动补值正确
- 转换 / 运算 / 方法行为正确

### 5.2 编译失败类

- 声明非法
- 类型不匹配
- 访问方式非法
- 初始化规则违反规范

### 5.3 编译告警类

- 不同枚举类型相等比较
- 可静态判定结果的比较表达式

### 5.4 运行时验证类

- `values()`
- `getValueOf()`
- `fromValue()`
- `toString()`
- `valueOf()`
- `getName()`
- 反向索引

---

## 6. 建议的最小示例集

### 6.1 数值枚举主样例

```ts
enum Color {
  Red,
  Green = 10,
  Blue
}

let c: Color = Color.Green
let i: int = c
let s: string = "" + c
let n1: string = c.getName()
let n2: string = Color[c]
```

### 6.2 字符串枚举主样例

```ts
enum State: string {
  Ready = "ready",
  Running = "running",
  Done = "done"
}

let s1: string = State.Ready
let s2: string = "" + State.Done
let ok: boolean = State.Ready < State.Running
```

### 6.3 诊断样例

```ts
const enum E1 { A, B } // error
enum E2 { A, A } // error
enum E3 { A, B = "x" } // error

enum A1 { X, Y }
enum A2 { X, Y }
let r = A1.X == A2.X // warning
```

---

## 7. 输出建议

如果后续需要把这份脑图继续落成自动化验证资产，建议拆成三层：

- `compile-pass`
- `compile-fail`
- `runtime-behavior`

每个测试点再带：

- `case id`
- `spec clause`
- `source snippet`
- `expected diagnostic / expected output`


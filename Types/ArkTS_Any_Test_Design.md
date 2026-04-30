# ArkTS Any 类型测试设计脑图与可执行测试点清单

## 1. 规范依据

本文仅基于你指定的 `spec_700` 规范整理，重点参考以下章节：

- `spec_700/3_types.rst`
- `spec_700/15_semantics.rst`
- `spec_700/7_expressions.rst`
- `spec_700/5_generics.rst`
- `spec_700/2_lexical.rst`
- `spec_700_concurrency/02_concurrency_async.rst`
- `spec_700_runtime/04_runtime_type_system.rst`
- `spec_700_runtime/06_language_representation_in_binary_file.rst`

其中与 `Any` 最直接相关的规范结论是：

- `Any` 是预定义类型，且是所有类型的超类型。
- `Any` 是预定义的 nullish-type。
- `Any` 没有方法和字段。
- 未显式约束的泛型类型参数，等价于 `extends Any`。
- `await` 的表达式参数可以是任意类型。
- 运行时文档明确区分语言级 `Any` 与 primitive `any`，二者不是同一概念。

## 2. 测试设计脑图

```mermaid
flowchart TB
  A["ArkTS Any 测试设计"]
  A --> B["1. 词法与命名"]
  A --> C["2. 基础类型语义"]
  A --> D["3. 与 Object 的差异"]
  A --> E["4. 赋值与子类型"]
  A --> F["5. 泛型"]
  A --> G["6. Effective Type"]
  A --> H["7. 表达式与上下文"]
  A --> I["8. 工具类型"]
  A --> J["9. Tuple"]
  A --> K["10. 异步并发"]
  A --> L["11. 运行时表示"]
  A --> M["12. 组合回归"]

  B --> B1["hard keyword"]
  B1 --> B11["Any 不能作为标识符名"]
  B1 --> B12["type/class/interface/var/function 参数名均应拒绝"]
  B --> B2["大小写区分"]
  B2 --> B21["Any 是语言类型名"]
  B2 --> B22["any 是运行时 primitive 标识"]
  B2 --> B23["二者不可混淆"]

  C --> C1["顶类型"]
  C1 --> C11["所有类型都应可赋给 Any"]
  C1 --> C12["基本类型到 Any"]
  C1 --> C13["引用类型到 Any"]
  C1 --> C14["null 到 Any"]
  C1 --> C15["undefined 到 Any"]
  C1 --> C16["never 到 Any"]
  C --> C2["nullish 属性"]
  C2 --> C21["Any 可承载 null"]
  C2 --> C22["Any 可承载 undefined"]
  C --> C3["成员能力"]
  C3 --> C31["Any 无字段"]
  C3 --> C32["Any 无方法"]
  C3 --> C33["Any 上成员访问应拒绝"]
  C3 --> C34["Any 上方法调用应拒绝"]

  D --> D1["Object <: Any"]
  D --> D2["null/undefined 到 Any"]
  D --> D3["null/undefined 不到 Object"]
  D --> D4["Object 有 Object 成员"]
  D --> D5["Any 无成员"]

  E --> E1["正向赋值"]
  E1 --> E11["任意 S 到 Any"]
  E --> E2["反向赋值"]
  E2 --> E21["Any 到具体类型需单独验证"]
  E --> E3["边界"]
  E3 --> E31["Any 与 never"]
  E3 --> E32["Any 与 union"]
  E3 --> E33["Any 与 Object"]

  F --> F1["默认约束"]
  F1 --> F11["T 等价 extends Any"]
  F --> F2["无约束 T 的限制"]
  F2 --> F21["不兼容 Object"]
  F2 --> F22["无字段可用"]
  F2 --> F23["无方法可用"]
  F --> F3["显式约束对比"]
  F3 --> F31["T"]
  F3 --> F32["T extends Any"]

  G --> G1["Any 的 effective type 仍为 Any"]
  G --> G2["函数参数 effective type 实例化为 Any"]
  G --> G3["rest 参数 effective type 实例化为 Any"]
  G --> G4["类型参数 effective type 为其约束"]

  H --> H1["数组字面量上下文为 Any"]
  H --> H2["数组字面量上下文为 Object"]
  H --> H3["await Any"]
  H --> H4["Awaited 推导"]

  I --> I1["NonNullable<Any>"]
  I --> I2["ReturnType<Function> = Any"]

  J --> J1["unsafeGet 返回 Any"]
  J --> J2["越界触发 runtime error"]

  K --> K1["async Promise<Any>"]
  K --> K2["await Any"]
  K --> K3["Promise<Any> 返回多种值"]

  L --> L1["Any 是 runtime top type"]
  L --> L2["Any 对应 FQN Y"]
  L --> L3["与 primitive any 区分"]

  M --> M1["Any + union"]
  M --> M2["Any + generic"]
  M --> M3["Any + function type"]
  M --> M4["Any + tuple"]
  M --> M5["Any + async"]
```

## 3. 可执行测试点清单表

说明：

- “预期编译结果”使用 `通过` / `失败`。
- “预期运行结果”中，编译失败用 `N/A`。
- 个别“失败”用例的报错文案以编译器实际输出为准，这里只约束错误性质。
- 个别由规范推导出的用例，已在场景中标注“规范推导”。

| 编号 | 场景 | 示例代码 | 预期编译结果 | 预期运行结果 |
|---|---|---|---|---|
| ANY-001 | `Any` 作为类型名可正常声明变量 | ```ts\nlet x: Any = 1\nconsole.log(x)\n``` | 通过 | 输出 `1` |
| ANY-002 | `Any` 是 hard keyword，不能作为变量名 | ```ts\nlet Any: int = 1\n``` | 失败 | N/A |
| ANY-003 | `Any` 是 hard keyword，不能作为函数名 | ```ts\nfunction Any(): void {}\n``` | 失败 | N/A |
| ANY-004 | `Any` 是 hard keyword，不能作为类名 | ```ts\nclass Any {}\n``` | 失败 | N/A |
| ANY-005 | `Any` 是 hard keyword，不能作为类型别名名 | ```ts\ntype Any = int\n``` | 失败 | N/A |
| ANY-006 | `Any` 可接收 `int` | ```ts\nlet x: Any = 123\nconsole.log(x)\n``` | 通过 | 输出 `123` |
| ANY-007 | `Any` 可接收 `string` | ```ts\nlet x: Any = \"abc\"\nconsole.log(x)\n``` | 通过 | 输出 `abc` |
| ANY-008 | `Any` 可接收 `boolean` | ```ts\nlet x: Any = true\nconsole.log(x)\n``` | 通过 | 输出 `true` |
| ANY-009 | `Any` 可接收 `double` | ```ts\nlet x: Any = 3.14\nconsole.log(x)\n``` | 通过 | 输出 `3.14` |
| ANY-010 | `Any` 可接收 `bigint` | ```ts\nlet x: Any = 123n\nconsole.log(x)\n``` | 通过 | 输出 `123n` 或等价 bigint 表示 |
| ANY-011 | `Any` 可接收 `null` | ```ts\nlet x: Any = null\nconsole.log(x)\n``` | 通过 | 输出 `null` |
| ANY-012 | `Any` 可接收 `undefined` | ```ts\nlet x: Any = undefined\nconsole.log(x)\n``` | 通过 | 输出 `undefined` |
| ANY-013 | `Any` 可接收类实例 | ```ts\nclass A {}\nlet x: Any = new A()\nconsole.log(x)\n``` | 通过 | 输出对象实例表示 |
| ANY-014 | `Any` 可接收接口实现对象 | ```ts\ninterface I { a: int }\nclass A implements I { a: int = 1 }\nlet x: Any = new A()\nconsole.log(x)\n``` | 通过 | 输出对象实例表示 |
| ANY-015 | `Any` 可接收数组 | ```ts\nlet x: Any = [1, 2, 3]\nconsole.log(x)\n``` | 通过 | 输出数组表示 |
| ANY-016 | `Any` 可接收元组 | ```ts\nlet x: Any = [1, \"a\"] as [int, string]\nconsole.log(x)\n``` | 通过 | 输出元组值表示 |
| ANY-017 | `Any` 可接收函数值 | ```ts\nlet x: Any = (): int => { return 1 }\nconsole.log(x)\n``` | 通过 | 输出函数对象表示 |
| ANY-018 | `Object` 可赋给 `Any` | ```ts\nlet o: Object = \"abc\"\nlet x: Any = o\nconsole.log(x)\n``` | 通过 | 输出 `abc` |
| ANY-019 | `null` 不能赋给 `Object`，用于对比 `Any` | ```ts\nlet o: Object = null\n``` | 失败 | N/A |
| ANY-020 | `undefined` 不能赋给 `Object`，用于对比 `Any` | ```ts\nlet o: Object = undefined\n``` | 失败 | N/A |
| ANY-021 | `Any` 无字段，直接访问字段应失败（规范推导） | ```ts\nlet x: Any = 1\nlet y = x.foo\n``` | 失败 | N/A |
| ANY-022 | `Any` 无方法，直接调用方法应失败（规范推导） | ```ts\nlet x: Any = \"abc\"\nlet y = x.toString()\n``` | 失败 | N/A |
| ANY-023 | `Object` 可调用 `toString`，用于对比 `Any` | ```ts\nlet x: Object = \"abc\"\nconsole.log(x.toString())\n``` | 通过 | 输出字符串表示 |
| ANY-024 | `Any` 变量未初始化时默认值可观察为 `undefined` | ```ts\nlet x: Any\nconsole.log(x)\n``` | 通过 | 输出 `undefined` |
| ANY-025 | `never` 可赋给 `Any` | ```ts\nfunction fail(): never { throw new Error(\"x\") }\nlet x: Any = fail()\n``` | 通过 | 运行时抛异常 |
| ANY-026 | 联合类型可赋给 `Any` | ```ts\nlet u: int | string = 1\nlet x: Any = u\nconsole.log(x)\n``` | 通过 | 输出 `1` |
| ANY-027 | `Any` 作为数组字面量上下文类型 | ```ts\nlet x: Any = [1, 2, 3]\nconsole.log(x)\n``` | 通过 | 输出数组表示 |
| ANY-028 | `Object` 作为数组字面量上下文类型 | ```ts\nlet x: Object = [1, 2, 3]\nconsole.log(x)\n``` | 通过 | 输出数组表示 |
| ANY-029 | 非法上下文类型中的数组字面量对比用例 | ```ts\nlet x: int = [1, 2, 3]\n``` | 失败 | N/A |
| ANY-030 | 无约束泛型参数等价 `extends Any` | ```ts\nfunction id<T>(x: T): T { return x }\nconsole.log(id<int>(1))\n``` | 通过 | 输出 `1` |
| ANY-031 | 显式 `T extends Any` 与无约束 `T` 一致 | ```ts\nfunction id<T extends Any>(x: T): T { return x }\nconsole.log(id<int>(1))\n``` | 通过 | 输出 `1` |
| ANY-032 | 无约束泛型参数上不能直接取字段（规范推导） | ```ts\nfunction f<T>(x: T): void {\n  let y = x.foo\n}\n``` | 失败 | N/A |
| ANY-033 | 无约束泛型参数上不能直接调方法（规范推导） | ```ts\nfunction f<T>(x: T): void {\n  x.toString()\n}\n``` | 失败 | N/A |
| ANY-034 | 约束为 `Object` 后可用 `Object` 成员，对比 `extends Any` | ```ts\nfunction f<T extends Object>(x: T): string {\n  return x.toString()\n}\nconsole.log(f<string>(\"abc\"))\n``` | 通过 | 输出 `abc` 或等价字符串表示 |
| ANY-035 | 泛型实参可为 `null`，验证 `Any` 约束的宽泛性 | ```ts\nfunction id<T>(x: T): T { return x }\nlet x = id<null>(null)\nconsole.log(x)\n``` | 通过 | 输出 `null` |
| ANY-036 | 泛型实参可为 `undefined`，验证 `Any` 约束的宽泛性 | ```ts\nfunction id<T>(x: T): T { return x }\nlet x = id<undefined>(undefined)\nconsole.log(x)\n``` | 通过 | 输出 `undefined` |
| ANY-037 | `ReturnType<Function>` 结果为 `Any` | ```ts\ntype R = ReturnType<Function>\nlet x: R = 1\nconsole.log(x)\n``` | 通过 | 输出 `1` |
| ANY-038 | `ReturnType<Function>` 可承载 `null` | ```ts\ntype R = ReturnType<Function>\nlet x: R = null\nconsole.log(x)\n``` | 通过 | 输出 `null` |
| ANY-039 | `NonNullable<Any>` 不能再接收 `null` | ```ts\nlet x: NonNullable<Any> = null\n``` | 失败 | N/A |
| ANY-040 | `NonNullable<Any>` 不能再接收 `undefined` | ```ts\nlet x: NonNullable<Any> = undefined\n``` | 失败 | N/A |
| ANY-041 | `NonNullable<Any>` 可接收普通非 nullish 值 | ```ts\nlet x: NonNullable<Any> = 1\nconsole.log(x)\n``` | 通过 | 输出 `1` |
| ANY-042 | `Tuple.unsafeGet` 返回类型为 `Any` | ```ts\nlet t: [int, string] = [1, \"a\"]\nlet x: Any = t.unsafeGet(0)\nconsole.log(x)\n``` | 通过 | 输出 `1` |
| ANY-043 | `Tuple.unsafeGet` 可取不同位置，统一为 `Any` | ```ts\nlet t: [int, string] = [1, \"a\"]\nlet x: Any = t.unsafeGet(1)\nconsole.log(x)\n``` | 通过 | 输出 `a` |
| ANY-044 | `Tuple.unsafeGet` 下标小于 0 时触发运行时错误 | ```ts\nlet t: [int, string] = [1, \"a\"]\nconsole.log(t.unsafeGet(-1))\n``` | 通过 | 运行时抛错 |
| ANY-045 | `Tuple.unsafeGet` 下标越界时触发运行时错误 | ```ts\nlet t: [int, string] = [1, \"a\"]\nconsole.log(t.unsafeGet(2))\n``` | 通过 | 运行时抛错 |
| ANY-050 | `await` 可作用于 `Any` 类型表达式 | ```ts\nasync function f(v: Any): Promise<Any> {\n  let x = await v\n  return x\n}\n``` | 通过 | 返回 `Promise<Any>`，值取决于 `v` |
| ANY-053 | `Promise<T>` 中 `T` 可以是 `Any` | ```ts\nasync function f(): Promise<Any> {\n  return 1\n}\n``` | 通过 | 返回 `Promise<Any>`，resolve 为 `1` |
| ANY-054 | `Promise<Any>` 可返回 `null` | ```ts\nasync function f(): Promise<Any> {\n  return null\n}\n``` | 通过 | 返回 `Promise<Any>`，resolve 为 `null` |
| ANY-055 | `Promise<Any>` 可返回对象 | ```ts\nclass A {}\nasync function f(): Promise<Any> {\n  return new A()\n}\n``` | 通过 | 返回 `Promise<Any>`，resolve 为对象实例 |
| ANY-056 | `instanceof` 可用于 `Any` 值参与判定 | ```ts\nclass A {}\nlet x: Any = new A()\nconsole.log(x instanceof A)\n``` | 通过 | 输出 `true` |
| ANY-057 | `typeof` 作用于 `Any` 变量，结果为 `string` | ```ts\nlet x: Any = 1\nlet t: string = typeof x\nconsole.log(t)\n``` | 通过 | 输出某个规范定义的字符串结果 |
| ANY-058 | `typeof` 作用于 `Any = null` 的变量 | ```ts\nlet x: Any = null\nconsole.log(typeof x)\n``` | 通过 | 输出运行时 `typeof` 结果 |
| ANY-059 | `Any` 可作为函数参数类型 | ```ts\nfunction f(x: Any): void {\n  console.log(x)\n}\nf(1)\nf(\"a\")\n``` | 通过 | 依次输出 `1`、`a` |
| ANY-060 | `Any` 可作为函数返回类型 | ```ts\nfunction f(flag: boolean): Any {\n  if (flag) { return 1 }\n  return \"a\"\n}\nconsole.log(f(true))\nconsole.log(f(false))\n``` | 通过 | 分别输出 `1`、`a` |
| ANY-061 | `Any` 可作为字段类型 | ```ts\nclass A {\n  value: Any = 1\n}\nconsole.log(new A().value)\n``` | 通过 | 输出 `1` |
| ANY-062 | `Any` 字段可被重新赋为不同类型值 | ```ts\nclass A {\n  value: Any = 1\n}\nlet a = new A()\na.value = \"x\"\nconsole.log(a.value)\n``` | 通过 | 输出 `x` |
| ANY-063 | `Any` 可作为数组元素类型 | ```ts\nlet arr: Any[] = [1, \"a\", null, undefined]\nconsole.log(arr)\n``` | 通过 | 输出数组表示 |
| ANY-064 | `Any[]` 可接收混合元素 | ```ts\nlet arr: Any[] = []\narr[0] = 1\narr[1] = \"a\"\narr[2] = true\nconsole.log(arr)\n``` | 通过 | 输出混合数组表示 |
| ANY-065 | `Any` 可作为联合类型成员 | ```ts\nlet x: Any | int = 1\nconsole.log(x)\n``` | 通过 | 输出 `1` |
| ANY-066 | `Any` 与 `Object` 对比，`Any` 可持有 `undefined` | ```ts\nlet x: Any = undefined\nconsole.log(x)\n``` | 通过 | 输出 `undefined` |
| ANY-067 | `Any` 变量参与 `if` 条件，验证可作为表达式值使用 | ```ts\nlet x: Any = 1\nif (x) {\n  console.log(\"T\")\n}\n``` | 通过 | 输出 `T` |
| ANY-068 | `Any = null` 参与 `if` 条件 | ```ts\nlet x: Any = null\nif (x) {\n  console.log(\"T\")\n} else {\n  console.log(\"F\")\n}\n``` | 通过 | 输出 `F` |
| ANY-069 | `Any = undefined` 参与 `if` 条件 | ```ts\nlet x: Any = undefined\nif (x) {\n  console.log(\"T\")\n} else {\n  console.log(\"F\")\n}\n``` | 通过 | 输出 `F` |
| ANY-070 | `Any` 作为泛型约束显式书写 | ```ts\nclass Box<T extends Any> {\n  value: T\n  constructor(value: T) { this.value = value }\n}\nconsole.log(new Box<int>(1).value)\n``` | 通过 | 输出 `1` |
| ANY-071 | `Any` 作为无约束泛型的隐式默认约束 | ```ts\nclass Box<T> {\n  value: T\n  constructor(value: T) { this.value = value }\n}\nconsole.log(new Box<int>(1).value)\n``` | 通过 | 输出 `1` |
| ANY-072 | 函数类型 effective type 场景下参数按 `Any` 处理的兼容性回归 | ```ts\nlet f: Function = (x: int, y: string): boolean => { return true }\nconsole.log(f)\n``` | 通过 | 输出函数对象表示 |
| ANY-073 | `ReturnType<Function>` 得到的 `Any` 可存对象 | ```ts\ntype R = ReturnType<Function>\nclass A {}\nlet x: R = new A()\nconsole.log(x)\n``` | 通过 | 输出对象实例表示 |
| ANY-074 | `ReturnType<Function>` 得到的 `Any` 可存 `undefined` | ```ts\ntype R = ReturnType<Function>\nlet x: R = undefined\nconsole.log(x)\n``` | 通过 | 输出 `undefined` |
| ANY-075 | `NonNullable<Any>` 可用于过滤 nullish 的回归场景 | ```ts\nfunction f(x: NonNullable<Any>): void {\n  console.log(x)\n}\nf(1)\n``` | 通过 | 输出 `1` |

## 4. 建议的测试文件分组

建议将执行用例按以下分组落盘，便于后续转成 XTS 或编译回归集：

- `any_lexical_keyword`
- `any_assignability_top_type`
- `any_vs_object_nullish`
- `any_generics_effective_type`
- `any_expression_context_and_await`
- `any_tuple_unsafe_get`
- `any_utility_types`
- `any_runtime_behavior_regression`

## 5. 设计备注

### 5.1 必测核心点

如果只先做第一批高优先级回归，建议优先覆盖这些编号：

- `ANY-002` ~ `ANY-005`
- `ANY-011` ~ `ANY-023`
- `ANY-030` ~ `ANY-040`
- `ANY-042` ~ `ANY-045`
- `ANY-050`
- `ANY-053` ~ `ANY-055`

### 5.2 需特别注意的规范口径

- 本文中的 `Any` 指语言规范中的预定义顶类型。
- 运行时文档中的 primitive `any` 不是同一个概念，不能混测。
- `Any` 上成员访问和方法调用失败，属于由“`Any` 没有方法和字段”推导出来的测试要求，实际编译报错文案以工具链为准。

### 5.3 已知待确认问题

- `ANY_FAIL_039_nonnullable_reject_null`
  设计预期：`let x: NonNullable<Any> = null` 应编译失败。
  当前验证结果：现有工具链编译并运行成功。
  处理状态：标记为“待与开发确认”的已知问题，暂不按普通用例修正。
- `ANY_FAIL_040_nonnullable_reject_undefined`
  设计预期：`let x: NonNullable<Any> = undefined` 应编译失败。
  当前验证结果：现有工具链编译并运行成功。
  处理状态：标记为“待与开发确认”的已知问题，暂不按普通用例修正。

## 6. 三类执行清单

### 6.1 compile-pass

这类用例要求编译通过；其中部分只校验“可编译”，部分还应校验标准输出或返回值。

`ANY-001, ANY-006, ANY-007, ANY-008, ANY-009, ANY-010, ANY-011, ANY-012, ANY-013, ANY-014, ANY-015, ANY-016, ANY-017, ANY-018, ANY-023, ANY-024, ANY-025, ANY-026, ANY-027, ANY-028, ANY-030, ANY-031, ANY-034, ANY-035, ANY-036, ANY-037, ANY-038, ANY-041, ANY-042, ANY-043, ANY-050, ANY-053, ANY-054, ANY-055, ANY-056, ANY-057, ANY-058, ANY-059, ANY-060, ANY-061, ANY-062, ANY-063, ANY-064, ANY-065, ANY-066, ANY-067, ANY-068, ANY-069, ANY-070, ANY-071, ANY-072, ANY-073, ANY-074, ANY-075`

### 6.2 compile-fail

这类用例要求编译失败，重点校验错误性质，不强绑具体报错文案。

`ANY-002, ANY-003, ANY-004, ANY-005, ANY-019, ANY-020, ANY-021, ANY-022, ANY-029, ANY-032, ANY-033, ANY-039, ANY-040`

### 6.3 runtime

这类用例要求先编译通过，再执行并校验运行时行为，包括正常输出和运行时抛错。

#### runtime-normal

`ANY-001, ANY-006, ANY-007, ANY-008, ANY-009, ANY-010, ANY-011, ANY-012, ANY-013, ANY-014, ANY-015, ANY-016, ANY-018, ANY-023, ANY-024, ANY-026, ANY-030, ANY-031, ANY-034, ANY-035, ANY-036, ANY-037, ANY-038, ANY-041, ANY-042, ANY-043, ANY-050, ANY-053, ANY-054, ANY-055, ANY-056, ANY-057, ANY-058, ANY-059, ANY-060, ANY-061, ANY-062, ANY-063, ANY-064, ANY-065, ANY-066, ANY-067, ANY-068, ANY-069, ANY-070, ANY-071, ANY-072, ANY-073, ANY-074, ANY-075`

#### runtime-error

`ANY-025, ANY-044, ANY-045`

## 7. .ets 用例落盘建议

### 7.1 目录结构

建议在 `Types` 章节下统一使用以下结构：

```text
Types/
├─ ArkTS_Any_Test_Design.md
└─ ets_cases/
   ├─ compile-pass/
   ├─ compile-fail/
   └─ runtime/
```

### 7.2 命名规则

建议文件名统一采用：

```text
any_XXX_<short_name>.ets
```

其中：

- `XXX` 为三位编号，和 `ANY-XXX` 对齐。
- `short_name` 使用稳定英文短语，便于脚本和报告检索。

### 7.3 首批文件命名映射

| 编号 | 建议文件名 | 分类 |
|---|---|---|
| ANY-001 | `any_001_declare_variable.ets` | compile-pass |
| ANY-002 | `any_002_keyword_as_variable.ets` | compile-fail |
| ANY-003 | `any_003_keyword_as_function.ets` | compile-fail |
| ANY-004 | `any_004_keyword_as_class.ets` | compile-fail |
| ANY-005 | `any_005_keyword_as_alias.ets` | compile-fail |
| ANY-011 | `any_011_accept_null.ets` | compile-pass |
| ANY-012 | `any_012_accept_undefined.ets` | compile-pass |
| ANY-019 | `any_019_object_reject_null.ets` | compile-fail |
| ANY-020 | `any_020_object_reject_undefined.ets` | compile-fail |
| ANY-021 | `any_021_no_field_access.ets` | compile-fail |
| ANY-022 | `any_022_no_method_call.ets` | compile-fail |
| ANY-030 | `any_030_generic_default_extends_any.ets` | compile-pass |
| ANY-031 | `any_031_explicit_extends_any.ets` | compile-pass |
| ANY-032 | `any_032_unconstrained_generic_no_field.ets` | compile-fail |
| ANY-033 | `any_033_unconstrained_generic_no_method.ets` | compile-fail |
| ANY-039 | `any_039_nonnullable_reject_null.ets` | compile-fail |
| ANY-040 | `any_040_nonnullable_reject_undefined.ets` | compile-fail |
| ANY-042 | `any_042_tuple_unsafe_get_first.ets` | runtime |
| ANY-043 | `any_043_tuple_unsafe_get_second.ets` | runtime |
| ANY-044 | `any_044_tuple_unsafe_get_negative_index.ets` | runtime |
| ANY-045 | `any_045_tuple_unsafe_get_oob.ets` | runtime |
| ANY-050 | `any_050_await_any_value.ets` | runtime |
| ANY-053 | `any_053_promise_of_any_accept_int.ets` | runtime |
| ANY-054 | `any_054_promise_of_any_accept_null.ets` | runtime |
| ANY-055 | `any_055_promise_of_any_accept_object.ets` | runtime |

### 7.4 全量文件生成顺序建议

建议分三批生成：

1. 先生成高价值负例：
   `ANY-002` ~ `ANY-005`, `ANY-019` ~ `ANY-022`, `ANY-032`, `ANY-033`, `ANY-039`, `ANY-040`
2. 再生成类型系统正例：
   `ANY-001`, `ANY-006` ~ `ANY-018`, `ANY-023` ~ `ANY-041`
3. 最后生成运行时用例：
   `ANY-042` ~ `ANY-075`

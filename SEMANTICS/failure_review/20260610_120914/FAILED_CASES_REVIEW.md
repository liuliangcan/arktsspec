# ArkTS Chapter 15 失败用例聚合审阅

- 报告批次：20260610_120914
- 原始报告：test_reports/20260610_120914/report.md
- 原始明细：test_reports/20260610_120914/results.csv
- 异常用例数：15
- 说明：基于更新后的编译器重新执行生成。

## 异常分布

| 章节 | 异常数 |
|---|---:|
| `15_08_smart_casts` | 5 |
| `15_11_overload_resolution` | 10 |

## 异常用例清单

| ID | 章节 | 期望 | 实际退出码 | 结果 |
|---|---|---|---:|---|
| `SEM_15_08_028_FAIL_function_declared_base_init_derived_member` | `15_08_smart_casts` | `compile-fail` | 0 | `UNEXPECTED_PASS` |
| `SEM_15_08_029_FAIL_function_declared_base_init_derived_assign` | `15_08_smart_casts` | `compile-fail` | 0 | `UNEXPECTED_PASS` |
| `SEM_15_08_030_FAIL_function_declared_base_from_derived_var_member` | `15_08_smart_casts` | `compile-fail` | 0 | `UNEXPECTED_PASS` |
| `SEM_15_08_035_FAIL_function_declared_base_after_call_member` | `15_08_smart_casts` | `compile-fail` | 0 | `UNEXPECTED_PASS` |
| `SEM_15_08_038_FAIL_SMART_FUNC_function_base_member_without_narrow` | `15_08_smart_casts` | `compile-fail` | 0 | `UNEXPECTED_PASS` |
| `SEM_15_11_025_RT_receiver_declared_base_function_scope` | `15_11_overload_resolution` | `runtime` | 1 | `UNEXPECTED_FAIL` |
| `SEM_15_11_027_RT_receiver_declared_base_direct_new_function` | `15_11_overload_resolution` | `runtime` | 1 | `UNEXPECTED_FAIL` |
| `SEM_15_11_029_RT_receiver_declared_base_from_return_function` | `15_11_overload_resolution` | `runtime` | 1 | `UNEXPECTED_FAIL` |
| `SEM_15_11_031_RT_receiver_declared_base_local_copy_global` | `15_11_overload_resolution` | `runtime` | 1 | `UNEXPECTED_FAIL` |
| `SEM_15_11_033_RT_receiver_declared_base_after_side_effect_call` | `15_11_overload_resolution` | `runtime` | 1 | `UNEXPECTED_FAIL` |
| `SEM_15_11_040_RT_SMART_FUNC_overload_declared_base_function` | `15_11_overload_resolution` | `runtime` | 1 | `UNEXPECTED_FAIL` |
| `SEM_15_11_047_PASS_ARCHIVE_parent_static_type_keeps_parent_generic` | `15_11_overload_resolution` | `compile-pass` | 1 | `UNEXPECTED_FAIL` |
| `SEM_15_11_060_FAIL_ARCHIVE_static_method_not_inherited_for_overload` | `15_11_overload_resolution` | `compile-fail` | 0 | `UNEXPECTED_PASS` |
| `SEM_15_11_062_PASS_ARCHIVE_subclass_reorders_explicit_overload` | `15_11_overload_resolution` | `compile-pass` | 1 | `UNEXPECTED_FAIL` |
| `SEM_15_11_073_PASS_ARCHIVE_declared_receiver_type_function_body` | `15_11_overload_resolution` | `compile-pass` | 1 | `UNEXPECTED_FAIL` |

## 逐用例审阅

### SEM_15_08_028_FAIL_function_declared_base_init_derived_member

- 章节：`15_08_smart_casts`
- 用例类型：`compile-fail`
- 期望：`compile-fail`
- 实际退出码：`0`
- 判定：`UNEXPECTED_PASS`
- 源码路径：`ets_cases/Semantic_Rules/15_08_smart_casts/compile-fail/SEM_15_08_028_FAIL_function_declared_base_init_derived_member.ets`
- 日志路径：`test_reports/20260610_120914/logs/15_08_smart_casts__compile-fail__SEM_15_08_028_FAIL_function_declared_base_init_derived_member.log`

#### 用例解释

变量 `b` 在函数体内声明为父类 `Base`，初始化为 `new Derived()`，随后直接调用 `Derived` 独有方法 `onlyDerived()`。预期编译失败，因为没有显式缩窄时应以声明静态类型 `Base` 检查；实际编译成功。

#### Java / Swift 对比表现

- Java：`Base b = new Derived(); b.onlyDerived();` 或 `Derived d = b;` 编译失败。Java 按变量声明静态类型检查，向下使用子类能力需要显式强转或 `instanceof` 模式变量。
- Swift：`let b: Base = Derived(); b.onlyDerived()` 或 `let d: Derived = b` 编译失败。Swift 也按声明静态类型检查，向下使用子类能力需要 `as?` 或 `as!`。

#### 测试设计

```markdown
| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_08_028_FAIL_function_declared_base_init_derived_member | 函数体内 `let b: Base = new Derived()` 后，未经过 `instanceof` 不应访问 `Derived` 独有成员。 | compile-fail |
| SEM_15_08_029_FAIL_function_declared_base_init_derived_assign | 函数体内 `let b: Base = new Derived()` 后，不应赋给 `Derived` 变量。 | compile-fail |
| SEM_15_08_030_FAIL_function_declared_base_from_derived_var_member | 函数体内 `let b: Base = d`，其中 `d: Derived`，未缩窄不应访问 `Derived` 独有成员。 | compile-fail |
```

#### 用例代码

```typescript
﻿/*
 * @id SEM_15_08_028_FAIL_function_declared_base_init_derived_member
 * @expect compile-fail
 * @section 15.8
 * @design 函数体内 Base 声明变量用 Derived 初始化，未显式缩窄不应访问 Derived 独有成员。
 */

class Base {}
class Derived extends Base {
  onlyDerived(): string {
    return "derived"
  }
}

function main(): void {
  let b: Base = new Derived()
  b.onlyDerived()
}




```

#### 执行日志

```text
开始使用 es2panda 编译 /mnt/d/work/spec/semantics15/ets_cases/Semantic_Rules/15_08_smart_casts/compile-fail/SEM_15_08_028_FAIL_function_declared_base_init_derived_member.ets...
编译 /mnt/d/work/spec/semantics15/ets_cases/Semantic_Rules/15_08_smart_casts/compile-fail/SEM_15_08_028_FAIL_function_declared_base_init_derived_member.ets 成功。
开始将 SEM_15_08_028_FAIL_function_declared_base_init_derived_member.abc 反汇编为 SEM_15_08_028_FAIL_function_declared_base_init_derived_member.txt...
反汇编 SEM_15_08_028_FAIL_function_declared_base_init_derived_member.abc 成功。
开始使用 ark 执行 SEM_15_08_028_FAIL_function_declared_base_init_derived_member.abc...
执行 SEM_15_08_028_FAIL_function_declared_base_init_derived_member.abc 成功。

```

### SEM_15_08_029_FAIL_function_declared_base_init_derived_assign

- 章节：`15_08_smart_casts`
- 用例类型：`compile-fail`
- 期望：`compile-fail`
- 实际退出码：`0`
- 判定：`UNEXPECTED_PASS`
- 源码路径：`ets_cases/Semantic_Rules/15_08_smart_casts/compile-fail/SEM_15_08_029_FAIL_function_declared_base_init_derived_assign.ets`
- 日志路径：`test_reports/20260610_120914/logs/15_08_smart_casts__compile-fail__SEM_15_08_029_FAIL_function_declared_base_init_derived_assign.log`

#### 用例解释

变量 `b` 声明为父类 `Base`，初始化为 `new Derived()`，随后直接赋给 `Derived` 变量。预期编译失败，因为父类声明变量不能自动向下赋给子类；实际编译成功。

#### Java / Swift 对比表现

- Java：`Base b = new Derived(); b.onlyDerived();` 或 `Derived d = b;` 编译失败。Java 按变量声明静态类型检查，向下使用子类能力需要显式强转或 `instanceof` 模式变量。
- Swift：`let b: Base = Derived(); b.onlyDerived()` 或 `let d: Derived = b` 编译失败。Swift 也按声明静态类型检查，向下使用子类能力需要 `as?` 或 `as!`。

#### 测试设计

```markdown
|---|---|---|
| SEM_15_08_028_FAIL_function_declared_base_init_derived_member | 函数体内 `let b: Base = new Derived()` 后，未经过 `instanceof` 不应访问 `Derived` 独有成员。 | compile-fail |
| SEM_15_08_029_FAIL_function_declared_base_init_derived_assign | 函数体内 `let b: Base = new Derived()` 后，不应赋给 `Derived` 变量。 | compile-fail |
| SEM_15_08_030_FAIL_function_declared_base_from_derived_var_member | 函数体内 `let b: Base = d`，其中 `d: Derived`，未缩窄不应访问 `Derived` 独有成员。 | compile-fail |
| SEM_15_08_031_FAIL_top_level_declared_base_init_derived_member | 顶层 `let b: Base = new Derived()` 后，未经过 `instanceof` 不应访问 `Derived` 独有成员。 | compile-fail |
```

#### 用例代码

```typescript
﻿/*
 * @id SEM_15_08_029_FAIL_function_declared_base_init_derived_assign
 * @expect compile-fail
 * @section 15.8
 * @design 函数体内 Base 声明变量用 Derived 初始化，不能直接赋给 Derived 变量。
 */

class Base {}
class Derived extends Base {}

function main(): void {
  let b: Base = new Derived()
  let d: Derived = b
}




```

#### 执行日志

```text
开始使用 es2panda 编译 /mnt/d/work/spec/semantics15/ets_cases/Semantic_Rules/15_08_smart_casts/compile-fail/SEM_15_08_029_FAIL_function_declared_base_init_derived_assign.ets...
编译 /mnt/d/work/spec/semantics15/ets_cases/Semantic_Rules/15_08_smart_casts/compile-fail/SEM_15_08_029_FAIL_function_declared_base_init_derived_assign.ets 成功。
开始将 SEM_15_08_029_FAIL_function_declared_base_init_derived_assign.abc 反汇编为 SEM_15_08_029_FAIL_function_declared_base_init_derived_assign.txt...
反汇编 SEM_15_08_029_FAIL_function_declared_base_init_derived_assign.abc 成功。
开始使用 ark 执行 SEM_15_08_029_FAIL_function_declared_base_init_derived_assign.abc...
执行 SEM_15_08_029_FAIL_function_declared_base_init_derived_assign.abc 成功。

```

### SEM_15_08_030_FAIL_function_declared_base_from_derived_var_member

- 章节：`15_08_smart_casts`
- 用例类型：`compile-fail`
- 期望：`compile-fail`
- 实际退出码：`0`
- 判定：`UNEXPECTED_PASS`
- 源码路径：`ets_cases/Semantic_Rules/15_08_smart_casts/compile-fail/SEM_15_08_030_FAIL_function_declared_base_from_derived_var_member.ets`
- 日志路径：`test_reports/20260610_120914/logs/15_08_smart_casts__compile-fail__SEM_15_08_030_FAIL_function_declared_base_from_derived_var_member.log`

#### 用例解释

先创建 `d: Derived`，再赋给 `b: Base`，随后通过 `b` 访问 `Derived` 独有方法。预期编译失败；实际编译成功，说明来源变量的子类信息被保留到了父类变量上。

#### Java / Swift 对比表现

- Java：`Base b = new Derived(); b.onlyDerived();` 或 `Derived d = b;` 编译失败。Java 按变量声明静态类型检查，向下使用子类能力需要显式强转或 `instanceof` 模式变量。
- Swift：`let b: Base = Derived(); b.onlyDerived()` 或 `let d: Derived = b` 编译失败。Swift 也按声明静态类型检查，向下使用子类能力需要 `as?` 或 `as!`。

#### 测试设计

```markdown
| SEM_15_08_028_FAIL_function_declared_base_init_derived_member | 函数体内 `let b: Base = new Derived()` 后，未经过 `instanceof` 不应访问 `Derived` 独有成员。 | compile-fail |
| SEM_15_08_029_FAIL_function_declared_base_init_derived_assign | 函数体内 `let b: Base = new Derived()` 后，不应赋给 `Derived` 变量。 | compile-fail |
| SEM_15_08_030_FAIL_function_declared_base_from_derived_var_member | 函数体内 `let b: Base = d`，其中 `d: Derived`，未缩窄不应访问 `Derived` 独有成员。 | compile-fail |
| SEM_15_08_031_FAIL_top_level_declared_base_init_derived_member | 顶层 `let b: Base = new Derived()` 后，未经过 `instanceof` 不应访问 `Derived` 独有成员。 | compile-fail |
| SEM_15_08_032_FAIL_parameter_declared_base_member | 函数参数 `b: Base` 即使实参为 `Derived`，函数体内也不应直接访问 `Derived` 独有成员。 | compile-fail |
```

#### 用例代码

```typescript
﻿/*
 * @id SEM_15_08_030_FAIL_function_declared_base_from_derived_var_member
 * @expect compile-fail
 * @section 15.8
 * @design 函数体内 Base 声明变量来自 Derived 变量，未显式缩窄不应访问 Derived 独有成员。
 */

class Base {}
class Derived extends Base {
  onlyDerived(): string {
    return "derived"
  }
}

function main(): void {
  let d: Derived = new Derived()
  let b: Base = d
  b.onlyDerived()
}




```

#### 执行日志

```text
开始使用 es2panda 编译 /mnt/d/work/spec/semantics15/ets_cases/Semantic_Rules/15_08_smart_casts/compile-fail/SEM_15_08_030_FAIL_function_declared_base_from_derived_var_member.ets...
编译 /mnt/d/work/spec/semantics15/ets_cases/Semantic_Rules/15_08_smart_casts/compile-fail/SEM_15_08_030_FAIL_function_declared_base_from_derived_var_member.ets 成功。
开始将 SEM_15_08_030_FAIL_function_declared_base_from_derived_var_member.abc 反汇编为 SEM_15_08_030_FAIL_function_declared_base_from_derived_var_member.txt...
反汇编 SEM_15_08_030_FAIL_function_declared_base_from_derived_var_member.abc 成功。
开始使用 ark 执行 SEM_15_08_030_FAIL_function_declared_base_from_derived_var_member.abc...
执行 SEM_15_08_030_FAIL_function_declared_base_from_derived_var_member.abc 成功。

```

### SEM_15_08_035_FAIL_function_declared_base_after_call_member

- 章节：`15_08_smart_casts`
- 用例类型：`compile-fail`
- 期望：`compile-fail`
- 实际退出码：`0`
- 判定：`UNEXPECTED_PASS`
- 源码路径：`ets_cases/Semantic_Rules/15_08_smart_casts/compile-fail/SEM_15_08_035_FAIL_function_declared_base_after_call_member.ets`
- 日志路径：`test_reports/20260610_120914/logs/15_08_smart_casts__compile-fail__SEM_15_08_035_FAIL_function_declared_base_after_call_member.log`

#### 用例解释

变量 `b: Base` 来源于 `Derived` 对象，中间经过 `sideEffect()`，之后仍直接访问 `Derived` 独有成员。预期编译失败；实际编译成功。

#### Java / Swift 对比表现

- Java：`Base b = new Derived(); b.onlyDerived();` 或 `Derived d = b;` 编译失败。Java 按变量声明静态类型检查，向下使用子类能力需要显式强转或 `instanceof` 模式变量。
- Swift：`let b: Base = Derived(); b.onlyDerived()` 或 `let d: Derived = b` 编译失败。Swift 也按声明静态类型检查，向下使用子类能力需要 `as?` 或 `as!`。

#### 测试设计

```markdown
| SEM_15_08_033_PASS_function_declared_base_instanceof_member | 函数体内 `b: Base` 经过 `instanceof Derived` 后可访问 `Derived` 独有成员。 | compile-pass |
| SEM_15_08_034_PASS_function_declared_base_reassigned_base | 函数体内 `b: Base = new Derived()` 后重新赋值为 `Base`，后续按 `Base` 使用。 | compile-pass |
| SEM_15_08_035_FAIL_function_declared_base_after_call_member | 函数体内 `b: Base = d` 后发生函数调用，不能假设仍保持 `Derived` 精确类型。 | compile-fail |

## 横切补充：智能转换与全局/函数体双重验证
```

#### 用例代码

```typescript
﻿/*
 * @id SEM_15_08_035_FAIL_function_declared_base_after_call_member
 * @expect compile-fail
 * @section 15.8
 * @design Base 声明变量由 Derived 初始化后经历函数调用，不能假设仍可按 Derived 独有成员使用。
 */

class Base {}
class Derived extends Base {
  onlyDerived(): string {
    return "derived"
  }
}

function sideEffect(): void {}

function main(): void {
  let d: Derived = new Derived()
  let b: Base = d
  sideEffect()
  b.onlyDerived()
}




```

#### 执行日志

```text
开始使用 es2panda 编译 /mnt/d/work/spec/semantics15/ets_cases/Semantic_Rules/15_08_smart_casts/compile-fail/SEM_15_08_035_FAIL_function_declared_base_after_call_member.ets...
编译 /mnt/d/work/spec/semantics15/ets_cases/Semantic_Rules/15_08_smart_casts/compile-fail/SEM_15_08_035_FAIL_function_declared_base_after_call_member.ets 成功。
开始将 SEM_15_08_035_FAIL_function_declared_base_after_call_member.abc 反汇编为 SEM_15_08_035_FAIL_function_declared_base_after_call_member.txt...
反汇编 SEM_15_08_035_FAIL_function_declared_base_after_call_member.abc 成功。
开始使用 ark 执行 SEM_15_08_035_FAIL_function_declared_base_after_call_member.abc...
执行 SEM_15_08_035_FAIL_function_declared_base_after_call_member.abc 成功。

```

### SEM_15_08_038_FAIL_SMART_FUNC_function_base_member_without_narrow

- 章节：`15_08_smart_casts`
- 用例类型：`compile-fail`
- 期望：`compile-fail`
- 实际退出码：`0`
- 判定：`UNEXPECTED_PASS`
- 源码路径：`ets_cases/Semantic_Rules/15_08_smart_casts/compile-fail/SEM_15_08_038_FAIL_SMART_FUNC_function_base_member_without_narrow.ets`
- 日志路径：`test_reports/20260610_120914/logs/15_08_smart_casts__compile-fail__SEM_15_08_038_FAIL_SMART_FUNC_function_base_member_without_narrow.log`

#### 用例解释

实例 `localBase` 声明为父类 `SmartBase`，实际赋值为子类 `SmartDerived`，随后访问子类独有方法 `onlyDerived()`。预期编译失败；实际编译成功。

#### Java / Swift 对比表现

- Java：`Base b = new Derived(); b.onlyDerived();` 或 `Derived d = b;` 编译失败。Java 按变量声明静态类型检查，向下使用子类能力需要显式强转或 `instanceof` 模式变量。
- Swift：`let b: Base = Derived(); b.onlyDerived()` 或 `let d: Derived = b` 编译失败。Swift 也按声明静态类型检查，向下使用子类能力需要 `as?` 或 `as!`。

#### 测试设计

```markdown
| SEM_15_08_036_PASS_SMART_FUNC_instanceof_narrowing | 函数体内 Base 值经过 instanceof Derived 显式缩窄后，允许按 Derived 使用。 | compile-pass |
| SEM_15_08_037_FAIL_SMART_GLOBAL_global_base_member_without_narrow | 顶层/全局 Base 声明变量即使初始化为 Derived，未显式缩窄也不应访问 Derived 独有成员。 | compile-fail |
| SEM_15_08_038_FAIL_SMART_FUNC_function_base_member_without_narrow | 函数体内 Base 声明变量即使初始化为 Derived，未显式缩窄也不应访问 Derived 独有成员。 | compile-fail |
| SEM_15_08_039_RT_SMART_GLOBAL_overload_declared_base_top_level | 顶层/全局 Base receiver 保存 Derived 对象后调用 overload，应按 Base 声明类型解析。 | runtime |

```

#### 用例代码

```typescript
﻿/*
 * @id SEM_15_08_038_FAIL_SMART_FUNC_function_base_member_without_narrow
 * @expect compile-fail
 * @section 15
 * @design 函数体内 Base 声明变量即使初始化为 Derived，未显式缩窄也不应访问 Derived 独有成员。
 * @note Cross-cutting smart type scope case: global/top-level and function-scope behavior must be checked for every section.
 */

class SmartBase {}
class SmartDerived extends SmartBase {
  onlyDerived(): string {
    return "derived"
  }
}

function main(): void {
  let localBase: SmartBase = new SmartDerived()
  let text: string = localBase.onlyDerived()
}




```

#### 执行日志

```text
开始使用 es2panda 编译 /mnt/d/work/spec/semantics15/ets_cases/Semantic_Rules/15_08_smart_casts/compile-fail/SEM_15_08_038_FAIL_SMART_FUNC_function_base_member_without_narrow.ets...
编译 /mnt/d/work/spec/semantics15/ets_cases/Semantic_Rules/15_08_smart_casts/compile-fail/SEM_15_08_038_FAIL_SMART_FUNC_function_base_member_without_narrow.ets 成功。
开始将 SEM_15_08_038_FAIL_SMART_FUNC_function_base_member_without_narrow.abc 反汇编为 SEM_15_08_038_FAIL_SMART_FUNC_function_base_member_without_narrow.txt...
反汇编 SEM_15_08_038_FAIL_SMART_FUNC_function_base_member_without_narrow.abc 成功。
开始使用 ark 执行 SEM_15_08_038_FAIL_SMART_FUNC_function_base_member_without_narrow.abc...
执行 SEM_15_08_038_FAIL_SMART_FUNC_function_base_member_without_narrow.abc 成功。

```

### SEM_15_11_025_RT_receiver_declared_base_function_scope

- 章节：`15_11_overload_resolution`
- 用例类型：`runtime`
- 期望：`runtime`
- 实际退出码：`1`
- 判定：`UNEXPECTED_FAIL`
- 源码路径：`ets_cases/Semantic_Rules/15_11_overload_resolution/runtime/SEM_15_11_025_RT_receiver_declared_base_function_scope.ets`
- 日志路径：`test_reports/20260610_120914/logs/15_11_overload_resolution__runtime__SEM_15_11_025_RT_receiver_declared_base_function_scope.log`

#### 用例解释

该用例验证父类声明 receiver 在函数体内的 overload 解析。预期按声明静态类型 `Base` 选择父类 overload；实际选择了子类更具体 overload，运行断言失败。日志关键现象：`expected equality failed: 'derived-int' === 'base-number'`。

#### Java / Swift 对比表现

- Java：overload 选择在编译期按 receiver 的声明静态类型决定；子类新增 overload 不会因为实际对象是子类就参与 `Base` 变量上的重载选择，只有同签名 override 才会动态派发。
- Swift：候选方法集合也来自静态类型；通过 `Base` 类型变量调用时，子类新增 overload 不参与选择，除非调用点经过显式向下转换。

#### 测试设计

```markdown
| ID | 用例点 | 预期 |
|---|---|---|
| SEM_15_11_025_RT_receiver_declared_base_function_scope | 函数体内 `let b: Base = d` 后调用 overload，应选择 `Base` overload set。 | runtime |
| SEM_15_11_026_RT_receiver_declared_base_top_level | 顶层 `let b: Base = d` 后调用 overload，应选择 `Base` overload set。 | runtime |
| SEM_15_11_027_RT_receiver_declared_base_direct_new_function | 函数体内 `let b: Base = new Derived()` 后调用 overload，应选择 `Base` overload set。 | runtime |
```

#### 用例代码

```typescript
﻿/*
 * @id SEM_15_11_025_RT_receiver_declared_base_function_scope
 * @expect runtime
 * @section 15.11
 * @design 函数体内：子类对象赋给父类声明变量后调用 overload，应按 receiver 声明静态类型 Base 的 overload set 解析。
 * @note Regression case from ArkTS_Overload_Java_Swift_Comparison_Report.md.
 */

class Base {
  overload pick { pickNumber, pickString }

  pickNumber(p: number): string {
    return "base-number"
  }

  pickString(p: string): string {
    return "base-string"
  }
}

class Derived extends Base {
  pickInt(p: int): string {
    return "derived-int"
  }

  overload pick { pickInt, pickNumber, pickString }
}

function main(): void {
  let d: Derived = new Derived()
  let b: Base = d

  arktest.assertEQ(d.pick(9), "derived-int")
  arktest.assertEQ(b.pick(9), "base-number")
}




```

#### 执行日志

```text
开始使用 es2panda 编译 /mnt/d/work/spec/semantics15/ets_cases/Semantic_Rules/15_11_overload_resolution/runtime/SEM_15_11_025_RT_receiver_declared_base_function_scope.ets...
编译 /mnt/d/work/spec/semantics15/ets_cases/Semantic_Rules/15_11_overload_resolution/runtime/SEM_15_11_025_RT_receiver_declared_base_function_scope.ets 成功。
开始将 SEM_15_11_025_RT_receiver_declared_base_function_scope.abc 反汇编为 SEM_15_11_025_RT_receiver_declared_base_function_scope.txt...
反汇编 SEM_15_11_025_RT_receiver_declared_base_function_scope.abc 成功。
开始使用 ark 执行 SEM_15_11_025_RT_receiver_declared_base_function_scope.abc...
expected equality failed: 'derived-int' === 'base-number'
Unhandled exception: std.core.AssertionError
AssertionError: expected equality failed: 'derived-int' === 'base-number'
	at std.core.AssertionError.<ctor> (Errors.ets:37:0)
	at std.testing.arktest.failingAssertion (arktest.ets:56:0)
	at std.testing.arktest.assertCommon (arktest.ets:43:0)
	at std.testing.arktest.assertEQ (arktest.ets:93:0)
	at SEM_15_11_025_RT_receiver_declared_base_function_scope.ETSGLOBAL.main (SEM_15_11_025_RT_receiver_declared_base_function_scope.ets:34:0)

执行 SEM_15_11_025_RT_receiver_declared_base_function_scope.abc 失败，退出。

```

### SEM_15_11_027_RT_receiver_declared_base_direct_new_function

- 章节：`15_11_overload_resolution`
- 用例类型：`runtime`
- 期望：`runtime`
- 实际退出码：`1`
- 判定：`UNEXPECTED_FAIL`
- 源码路径：`ets_cases/Semantic_Rules/15_11_overload_resolution/runtime/SEM_15_11_027_RT_receiver_declared_base_direct_new_function.ets`
- 日志路径：`test_reports/20260610_120914/logs/15_11_overload_resolution__runtime__SEM_15_11_027_RT_receiver_declared_base_direct_new_function.log`

#### 用例解释

该用例验证父类声明 receiver 在函数体内的 overload 解析。预期按声明静态类型 `Base` 选择父类 overload；实际选择了子类更具体 overload，运行断言失败。日志关键现象：`expected equality failed: 'derived-int' === 'base-number'`。

#### Java / Swift 对比表现

- Java：overload 选择在编译期按 receiver 的声明静态类型决定；子类新增 overload 不会因为实际对象是子类就参与 `Base` 变量上的重载选择，只有同签名 override 才会动态派发。
- Swift：候选方法集合也来自静态类型；通过 `Base` 类型变量调用时，子类新增 overload 不参与选择，除非调用点经过显式向下转换。

#### 测试设计

```markdown
| SEM_15_11_025_RT_receiver_declared_base_function_scope | 函数体内 `let b: Base = d` 后调用 overload，应选择 `Base` overload set。 | runtime |
| SEM_15_11_026_RT_receiver_declared_base_top_level | 顶层 `let b: Base = d` 后调用 overload，应选择 `Base` overload set。 | runtime |
| SEM_15_11_027_RT_receiver_declared_base_direct_new_function | 函数体内 `let b: Base = new Derived()` 后调用 overload，应选择 `Base` overload set。 | runtime |
| SEM_15_11_028_RT_receiver_declared_base_parameter_function | 函数参数 `b: Base` 接收 `Derived` 实参后调用 overload，应选择 `Base` overload set。 | runtime |
| SEM_15_11_029_RT_receiver_declared_base_from_return_function | 函数返回 `Derived` 但赋给 `Base` 后调用 overload，应选择 `Base` overload set。 | runtime |
```

#### 用例代码

```typescript
﻿/*
 * @id SEM_15_11_027_RT_receiver_declared_base_direct_new_function
 * @expect runtime
 * @section 15.11
 * @design 函数体内 let b: Base = new Derived() 后调用 overload，应选择 Base overload set。
 */

class Base {
  overload pick { pickNumber, pickString }
  pickNumber(p: number): string { return "base-number" }
  pickString(p: string): string { return "base-string" }
}
class Derived extends Base {
  pickInt(p: int): string { return "derived-int" }
  overload pick { pickInt, pickNumber, pickString }
}

function main(): void {
  let b: Base = new Derived()
  arktest.assertEQ(b.pick(9), "base-number")
}




```

#### 执行日志

```text
开始使用 es2panda 编译 /mnt/d/work/spec/semantics15/ets_cases/Semantic_Rules/15_11_overload_resolution/runtime/SEM_15_11_027_RT_receiver_declared_base_direct_new_function.ets...
编译 /mnt/d/work/spec/semantics15/ets_cases/Semantic_Rules/15_11_overload_resolution/runtime/SEM_15_11_027_RT_receiver_declared_base_direct_new_function.ets 成功。
开始将 SEM_15_11_027_RT_receiver_declared_base_direct_new_function.abc 反汇编为 SEM_15_11_027_RT_receiver_declared_base_direct_new_function.txt...
反汇编 SEM_15_11_027_RT_receiver_declared_base_direct_new_function.abc 成功。
开始使用 ark 执行 SEM_15_11_027_RT_receiver_declared_base_direct_new_function.abc...
expected equality failed: 'derived-int' === 'base-number'
Unhandled exception: std.core.AssertionError
AssertionError: expected equality failed: 'derived-int' === 'base-number'
	at std.core.AssertionError.<ctor> (Errors.ets:37:0)
	at std.testing.arktest.failingAssertion (arktest.ets:56:0)
	at std.testing.arktest.assertCommon (arktest.ets:43:0)
	at std.testing.arktest.assertEQ (arktest.ets:93:0)
	at SEM_15_11_027_RT_receiver_declared_base_direct_new_function.ETSGLOBAL.main (SEM_15_11_027_RT_receiver_declared_base_direct_new_function.ets:20:0)

执行 SEM_15_11_027_RT_receiver_declared_base_direct_new_function.abc 失败，退出。

```

### SEM_15_11_029_RT_receiver_declared_base_from_return_function

- 章节：`15_11_overload_resolution`
- 用例类型：`runtime`
- 期望：`runtime`
- 实际退出码：`1`
- 判定：`UNEXPECTED_FAIL`
- 源码路径：`ets_cases/Semantic_Rules/15_11_overload_resolution/runtime/SEM_15_11_029_RT_receiver_declared_base_from_return_function.ets`
- 日志路径：`test_reports/20260610_120914/logs/15_11_overload_resolution__runtime__SEM_15_11_029_RT_receiver_declared_base_from_return_function.log`

#### 用例解释

该用例验证父类声明 receiver 在函数体内的 overload 解析。预期按声明静态类型 `Base` 选择父类 overload；实际选择了子类更具体 overload，运行断言失败。日志关键现象：`expected equality failed: 'derived-int' === 'base-number'`。

#### Java / Swift 对比表现

- Java：overload 选择在编译期按 receiver 的声明静态类型决定；子类新增 overload 不会因为实际对象是子类就参与 `Base` 变量上的重载选择，只有同签名 override 才会动态派发。
- Swift：候选方法集合也来自静态类型；通过 `Base` 类型变量调用时，子类新增 overload 不参与选择，除非调用点经过显式向下转换。

#### 测试设计

```markdown
| SEM_15_11_027_RT_receiver_declared_base_direct_new_function | 函数体内 `let b: Base = new Derived()` 后调用 overload，应选择 `Base` overload set。 | runtime |
| SEM_15_11_028_RT_receiver_declared_base_parameter_function | 函数参数 `b: Base` 接收 `Derived` 实参后调用 overload，应选择 `Base` overload set。 | runtime |
| SEM_15_11_029_RT_receiver_declared_base_from_return_function | 函数返回 `Derived` 但赋给 `Base` 后调用 overload，应选择 `Base` overload set。 | runtime |
| SEM_15_11_030_RT_receiver_declared_base_field_access | 字段声明为 `Base` 且保存 `Derived` 后调用 overload，应选择 `Base` overload set。 | runtime |
| SEM_15_11_031_RT_receiver_declared_base_local_copy_global | 全局 `Derived` 复制到函数局部 `Base` 后调用 overload，应选择 `Base` overload set。 | runtime |
```

#### 用例代码

```typescript
﻿/*
 * @id SEM_15_11_029_RT_receiver_declared_base_from_return_function
 * @expect runtime
 * @section 15.11
 * @design 函数返回 Derived 但赋给 Base 后调用 overload，应选择 Base overload set。
 */

class Base {
  overload pick { pickNumber, pickString }
  pickNumber(p: number): string { return "base-number" }
  pickString(p: string): string { return "base-string" }
}
class Derived extends Base {
  pickInt(p: int): string { return "derived-int" }
  overload pick { pickInt, pickNumber, pickString }
}

function makeDerived(): Derived {
  return new Derived()
}

function main(): void {
  let b: Base = makeDerived()
  arktest.assertEQ(b.pick(9), "base-number")
}




```

#### 执行日志

```text
开始使用 es2panda 编译 /mnt/d/work/spec/semantics15/ets_cases/Semantic_Rules/15_11_overload_resolution/runtime/SEM_15_11_029_RT_receiver_declared_base_from_return_function.ets...
编译 /mnt/d/work/spec/semantics15/ets_cases/Semantic_Rules/15_11_overload_resolution/runtime/SEM_15_11_029_RT_receiver_declared_base_from_return_function.ets 成功。
开始将 SEM_15_11_029_RT_receiver_declared_base_from_return_function.abc 反汇编为 SEM_15_11_029_RT_receiver_declared_base_from_return_function.txt...
反汇编 SEM_15_11_029_RT_receiver_declared_base_from_return_function.abc 成功。
开始使用 ark 执行 SEM_15_11_029_RT_receiver_declared_base_from_return_function.abc...
expected equality failed: 'derived-int' === 'base-number'
Unhandled exception: std.core.AssertionError
AssertionError: expected equality failed: 'derived-int' === 'base-number'
	at std.core.AssertionError.<ctor> (Errors.ets:37:0)
	at std.testing.arktest.failingAssertion (arktest.ets:56:0)
	at std.testing.arktest.assertCommon (arktest.ets:43:0)
	at std.testing.arktest.assertEQ (arktest.ets:93:0)
	at SEM_15_11_029_RT_receiver_declared_base_from_return_function.ETSGLOBAL.main (SEM_15_11_029_RT_receiver_declared_base_from_return_function.ets:24:0)

执行 SEM_15_11_029_RT_receiver_declared_base_from_return_function.abc 失败，退出。

```

### SEM_15_11_031_RT_receiver_declared_base_local_copy_global

- 章节：`15_11_overload_resolution`
- 用例类型：`runtime`
- 期望：`runtime`
- 实际退出码：`1`
- 判定：`UNEXPECTED_FAIL`
- 源码路径：`ets_cases/Semantic_Rules/15_11_overload_resolution/runtime/SEM_15_11_031_RT_receiver_declared_base_local_copy_global.ets`
- 日志路径：`test_reports/20260610_120914/logs/15_11_overload_resolution__runtime__SEM_15_11_031_RT_receiver_declared_base_local_copy_global.log`

#### 用例解释

该用例验证父类声明 receiver 在函数体内的 overload 解析。预期按声明静态类型 `Base` 选择父类 overload；实际选择了子类更具体 overload，运行断言失败。日志关键现象：`expected equality failed: 'derived-int' === 'base-number'`。

#### Java / Swift 对比表现

- Java：overload 选择在编译期按 receiver 的声明静态类型决定；子类新增 overload 不会因为实际对象是子类就参与 `Base` 变量上的重载选择，只有同签名 override 才会动态派发。
- Swift：候选方法集合也来自静态类型；通过 `Base` 类型变量调用时，子类新增 overload 不参与选择，除非调用点经过显式向下转换。

#### 测试设计

```markdown
| SEM_15_11_029_RT_receiver_declared_base_from_return_function | 函数返回 `Derived` 但赋给 `Base` 后调用 overload，应选择 `Base` overload set。 | runtime |
| SEM_15_11_030_RT_receiver_declared_base_field_access | 字段声明为 `Base` 且保存 `Derived` 后调用 overload，应选择 `Base` overload set。 | runtime |
| SEM_15_11_031_RT_receiver_declared_base_local_copy_global | 全局 `Derived` 复制到函数局部 `Base` 后调用 overload，应选择 `Base` overload set。 | runtime |
| SEM_15_11_032_RT_receiver_declared_base_after_reassignment | `Base` 局部变量先保存 `Derived` 再重新赋值为 `Base`，调用 overload 应选择 `Base` overload set。 | runtime |
| SEM_15_11_033_RT_receiver_declared_base_after_side_effect_call | `Base` 局部变量由 `Derived` 初始化后经历普通函数调用，调用 overload 仍应基于声明类型。 | runtime |
```

#### 用例代码

```typescript
﻿/*
 * @id SEM_15_11_031_RT_receiver_declared_base_local_copy_global
 * @expect runtime
 * @section 15.11
 * @design 全局 Derived 复制到函数局部 Base 后调用 overload，应选择 Base overload set。
 */

class Base {
  overload pick { pickNumber, pickString }
  pickNumber(p: number): string { return "base-number" }
  pickString(p: string): string { return "base-string" }
}
class Derived extends Base {
  pickInt(p: int): string { return "derived-int" }
  overload pick { pickInt, pickNumber, pickString }
}

let gd: Derived = new Derived()

function main(): void {
  let b: Base = gd
  arktest.assertEQ(b.pick(9), "base-number")
}




```

#### 执行日志

```text
开始使用 es2panda 编译 /mnt/d/work/spec/semantics15/ets_cases/Semantic_Rules/15_11_overload_resolution/runtime/SEM_15_11_031_RT_receiver_declared_base_local_copy_global.ets...
编译 /mnt/d/work/spec/semantics15/ets_cases/Semantic_Rules/15_11_overload_resolution/runtime/SEM_15_11_031_RT_receiver_declared_base_local_copy_global.ets 成功。
开始将 SEM_15_11_031_RT_receiver_declared_base_local_copy_global.abc 反汇编为 SEM_15_11_031_RT_receiver_declared_base_local_copy_global.txt...
反汇编 SEM_15_11_031_RT_receiver_declared_base_local_copy_global.abc 成功。
开始使用 ark 执行 SEM_15_11_031_RT_receiver_declared_base_local_copy_global.abc...
expected equality failed: 'derived-int' === 'base-number'
Unhandled exception: std.core.AssertionError
AssertionError: expected equality failed: 'derived-int' === 'base-number'
	at std.core.AssertionError.<ctor> (Errors.ets:37:0)
	at std.testing.arktest.failingAssertion (arktest.ets:56:0)
	at std.testing.arktest.assertCommon (arktest.ets:43:0)
	at std.testing.arktest.assertEQ (arktest.ets:93:0)
	at SEM_15_11_031_RT_receiver_declared_base_local_copy_global.ETSGLOBAL.main (SEM_15_11_031_RT_receiver_declared_base_local_copy_global.ets:22:0)

执行 SEM_15_11_031_RT_receiver_declared_base_local_copy_global.abc 失败，退出。

```

### SEM_15_11_033_RT_receiver_declared_base_after_side_effect_call

- 章节：`15_11_overload_resolution`
- 用例类型：`runtime`
- 期望：`runtime`
- 实际退出码：`1`
- 判定：`UNEXPECTED_FAIL`
- 源码路径：`ets_cases/Semantic_Rules/15_11_overload_resolution/runtime/SEM_15_11_033_RT_receiver_declared_base_after_side_effect_call.ets`
- 日志路径：`test_reports/20260610_120914/logs/15_11_overload_resolution__runtime__SEM_15_11_033_RT_receiver_declared_base_after_side_effect_call.log`

#### 用例解释

该用例验证父类声明 receiver 在函数体内的 overload 解析。预期按声明静态类型 `Base` 选择父类 overload；实际选择了子类更具体 overload，运行断言失败。日志关键现象：`expected equality failed: 'derived-int' === 'base-number'`。

#### Java / Swift 对比表现

- Java：overload 选择在编译期按 receiver 的声明静态类型决定；子类新增 overload 不会因为实际对象是子类就参与 `Base` 变量上的重载选择，只有同签名 override 才会动态派发。
- Swift：候选方法集合也来自静态类型；通过 `Base` 类型变量调用时，子类新增 overload 不参与选择，除非调用点经过显式向下转换。

#### 测试设计

```markdown
| SEM_15_11_031_RT_receiver_declared_base_local_copy_global | 全局 `Derived` 复制到函数局部 `Base` 后调用 overload，应选择 `Base` overload set。 | runtime |
| SEM_15_11_032_RT_receiver_declared_base_after_reassignment | `Base` 局部变量先保存 `Derived` 再重新赋值为 `Base`，调用 overload 应选择 `Base` overload set。 | runtime |
| SEM_15_11_033_RT_receiver_declared_base_after_side_effect_call | `Base` 局部变量由 `Derived` 初始化后经历普通函数调用，调用 overload 仍应基于声明类型。 | runtime |
| SEM_15_11_034_RT_receiver_declared_base_explicit_cast | `Derived` 显式 cast 为 `Base` 后调用 overload，应选择 `Base` overload set。 | runtime |
| SEM_15_11_035_RT_receiver_declared_derived_still_derived | receiver 声明类型为 `Derived` 时调用 overload，应选择 `Derived` overload set，作为对照正例。 | runtime |
```

#### 用例代码

```typescript
﻿/*
 * @id SEM_15_11_033_RT_receiver_declared_base_after_side_effect_call
 * @expect runtime
 * @section 15.11
 * @design Base 局部变量由 Derived 初始化后经历普通函数调用，调用 overload 仍应基于声明类型。
 */

class Base {
  overload pick { pickNumber, pickString }
  pickNumber(p: number): string { return "base-number" }
  pickString(p: string): string { return "base-string" }
}
class Derived extends Base {
  pickInt(p: int): string { return "derived-int" }
  overload pick { pickInt, pickNumber, pickString }
}

function sideEffect(): void {}

function main(): void {
  let b: Base = new Derived()
  sideEffect()
  arktest.assertEQ(b.pick(9), "base-number")
}




```

#### 执行日志

```text
开始使用 es2panda 编译 /mnt/d/work/spec/semantics15/ets_cases/Semantic_Rules/15_11_overload_resolution/runtime/SEM_15_11_033_RT_receiver_declared_base_after_side_effect_call.ets...
编译 /mnt/d/work/spec/semantics15/ets_cases/Semantic_Rules/15_11_overload_resolution/runtime/SEM_15_11_033_RT_receiver_declared_base_after_side_effect_call.ets 成功。
开始将 SEM_15_11_033_RT_receiver_declared_base_after_side_effect_call.abc 反汇编为 SEM_15_11_033_RT_receiver_declared_base_after_side_effect_call.txt...
反汇编 SEM_15_11_033_RT_receiver_declared_base_after_side_effect_call.abc 成功。
开始使用 ark 执行 SEM_15_11_033_RT_receiver_declared_base_after_side_effect_call.abc...
expected equality failed: 'derived-int' === 'base-number'
Unhandled exception: std.core.AssertionError
AssertionError: expected equality failed: 'derived-int' === 'base-number'
	at std.core.AssertionError.<ctor> (Errors.ets:37:0)
	at std.testing.arktest.failingAssertion (arktest.ets:56:0)
	at std.testing.arktest.assertCommon (arktest.ets:43:0)
	at std.testing.arktest.assertEQ (arktest.ets:93:0)
	at SEM_15_11_033_RT_receiver_declared_base_after_side_effect_call.ETSGLOBAL.main (SEM_15_11_033_RT_receiver_declared_base_after_side_effect_call.ets:23:0)

执行 SEM_15_11_033_RT_receiver_declared_base_after_side_effect_call.abc 失败，退出。

```

### SEM_15_11_040_RT_SMART_FUNC_overload_declared_base_function

- 章节：`15_11_overload_resolution`
- 用例类型：`runtime`
- 期望：`runtime`
- 实际退出码：`1`
- 判定：`UNEXPECTED_FAIL`
- 源码路径：`ets_cases/Semantic_Rules/15_11_overload_resolution/runtime/SEM_15_11_040_RT_SMART_FUNC_overload_declared_base_function.ets`
- 日志路径：`test_reports/20260610_120914/logs/15_11_overload_resolution__runtime__SEM_15_11_040_RT_SMART_FUNC_overload_declared_base_function.log`

#### 用例解释

该用例验证父类声明 receiver 在函数体内的 overload 解析。预期按声明静态类型 `Base` 选择父类 overload；实际选择了子类更具体 overload，运行断言失败。日志关键现象：`expected equality failed: 'derived-int' === 'base-number'`。

#### Java / Swift 对比表现

- Java：overload 选择在编译期按 receiver 的声明静态类型决定；子类新增 overload 不会因为实际对象是子类就参与 `Base` 变量上的重载选择，只有同签名 override 才会动态派发。
- Swift：候选方法集合也来自静态类型；通过 `Base` 类型变量调用时，子类新增 overload 不参与选择，除非调用点经过显式向下转换。

#### 测试设计

```markdown
| SEM_15_11_038_FAIL_SMART_GLOBAL_global_base_member_without_narrow | 顶层/全局 Base 声明变量即使初始化为 Derived，未显式缩窄也不应访问 Derived 独有成员。 | compile-fail |
| SEM_15_11_039_RT_SMART_GLOBAL_overload_declared_base_top_level | 顶层/全局 Base receiver 保存 Derived 对象后调用 overload，应按 Base 声明类型解析。 | runtime |
| SEM_15_11_040_RT_SMART_FUNC_overload_declared_base_function | 函数体内 Base receiver 保存 Derived 对象后调用 overload，应按 Base 声明类型解析。 | runtime |


```

#### 用例代码

```typescript
/*
 * @id SEM_15_11_040_RT_SMART_FUNC_overload_declared_base_function
 * @expect runtime
 * @section 15
 * @design 函数体内 Base receiver 保存 Derived 对象后调用 overload，应按 Base 声明类型解析。
 * @note Cross-cutting smart type scope case: global/top-level and function-scope behavior must be checked for every section.
 */

class OverBase {
  overload pick { pickNumber, pickString }
  pickNumber(p: number): string { return "base-number" }
  pickString(p: string): string { return "base-string" }
}

class OverDerived extends OverBase {
  pickInt(p: int): string { return "derived-int" }
  overload pick { pickInt, pickNumber, pickString }
}

function main(): void {
  let localDerived: OverDerived = new OverDerived()
  let localBase: OverBase = localDerived
  arktest.assertEQ(localBase.pick(9), "base-number")
}




```

#### 执行日志

```text
开始使用 es2panda 编译 /mnt/d/work/spec/semantics15/ets_cases/Semantic_Rules/15_11_overload_resolution/runtime/SEM_15_11_040_RT_SMART_FUNC_overload_declared_base_function.ets...
编译 /mnt/d/work/spec/semantics15/ets_cases/Semantic_Rules/15_11_overload_resolution/runtime/SEM_15_11_040_RT_SMART_FUNC_overload_declared_base_function.ets 成功。
开始将 SEM_15_11_040_RT_SMART_FUNC_overload_declared_base_function.abc 反汇编为 SEM_15_11_040_RT_SMART_FUNC_overload_declared_base_function.txt...
反汇编 SEM_15_11_040_RT_SMART_FUNC_overload_declared_base_function.abc 成功。
开始使用 ark 执行 SEM_15_11_040_RT_SMART_FUNC_overload_declared_base_function.abc...
expected equality failed: 'derived-int' === 'base-number'
Unhandled exception: std.core.AssertionError
AssertionError: expected equality failed: 'derived-int' === 'base-number'
	at std.core.AssertionError.<ctor> (Errors.ets:37:0)
	at std.testing.arktest.failingAssertion (arktest.ets:56:0)
	at std.testing.arktest.assertCommon (arktest.ets:43:0)
	at std.testing.arktest.assertEQ (arktest.ets:93:0)
	at SEM_15_11_040_RT_SMART_FUNC_overload_declared_base_function.ETSGLOBAL.main (SEM_15_11_040_RT_SMART_FUNC_overload_declared_base_function.ets:23:0)

执行 SEM_15_11_040_RT_SMART_FUNC_overload_declared_base_function.abc 失败，退出。

```

### SEM_15_11_047_PASS_ARCHIVE_parent_static_type_keeps_parent_generic

- 章节：`15_11_overload_resolution`
- 用例类型：`compile-pass`
- 期望：`compile-pass`
- 实际退出码：`1`
- 判定：`UNEXPECTED_FAIL`
- 源码路径：`ets_cases/Semantic_Rules/15_11_overload_resolution/compile-pass/SEM_15_11_047_PASS_ARCHIVE_parent_static_type_keeps_parent_generic.ets`
- 日志路径：`test_reports/20260610_120914/logs/15_11_overload_resolution__compile-pass__SEM_15_11_047_PASS_ARCHIVE_parent_static_type_keeps_parent_generic.log`

#### 用例解释

该归档用例验证父类声明 receiver 调用泛型方法时是否保持父类 overload set。对象实际为子类，但变量声明为父类，预期调用父类泛型方法并保持 `res == 1`；实际运行断言失败。日志关键现象：`expected true but was false`。

#### Java / Swift 对比表现

- Java：overload 选择在编译期按 receiver 的声明静态类型决定；子类新增 overload 不会因为实际对象是子类就参与 `Base` 变量上的重载选择，只有同签名 override 才会动态派发。
- Swift：候选方法集合也来自静态类型；通过 `Base` 类型变量调用时，子类新增 overload 不参与选择，除非调用点经过显式向下转换。

#### 测试设计

```markdown
| SEM_15_11_045_PASS_ARCHIVE_explicit_null_generic_selects_parent | 归档吸纳：explicit null generic selects parent。来源 `NullishOverloadResolution\compile-pass\SEM_PASS_003_explicit_null_generic_selects_parent.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |
| SEM_15_11_046_PASS_ARCHIVE_object_selects_child_overload | 归档吸纳：object selects child overload。来源 `NullishOverloadResolution\compile-pass\SEM_PASS_004_object_selects_child_overload.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |
| SEM_15_11_047_PASS_ARCHIVE_parent_static_type_keeps_parent_generic | 归档吸纳：parent static type keeps parent generic。来源 `NullishOverloadResolution\compile-pass\SEM_PASS_005_parent_static_type_keeps_parent_generic.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |
| SEM_15_11_048_PASS_ARCHIVE_parent_static_type_null_keeps_parent_generic | 归档吸纳：parent static type null keeps parent generic。来源 `NullishOverloadResolution\compile-pass\SEM_PASS_006_parent_static_type_null_keeps_parent_generic.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |
| SEM_15_11_049_RT_ARCHIVE_null_selects_inherited_generic_method | 归档吸纳：null selects inherited generic method。来源 `NullishOverloadResolution\runtime\SEM_RT_001_null_selects_inherited_generic_method.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | runtime |
```

#### 用例代码

```typescript
/*
 * @id SEM_15_11_047_PASS_ARCHIVE_parent_static_type_keeps_parent_generic
 * @expect compile-pass
 * @section 15.11
 * @design 归档吸纳：parent static type keeps parent generic。来源 `NullishOverloadResolution\compile-pass\SEM_PASS_005_parent_static_type_keeps_parent_generic.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。
 * @source D:\work\spec\arkts-spec\SEMANTICS\ets_cases\NullishOverloadResolution\compile-pass\SEM_PASS_005_parent_static_type_keeps_parent_generic.ets
 */

class SemPass005Parent {
  res: int = 0

  testedMethod<A>(p: A): SemPass005Parent {
    this.res = 1
    return new SemPass005Parent()
  }
}

class SemPass005Child extends SemPass005Parent {
  testedMethod(p: Object): SemPass005Child {
    this.res = 2
    return new SemPass005Child()
  }
}

function main(): void {
  let c: SemPass005Child = new SemPass005Child()
  let p: SemPass005Parent = c
  p.testedMethod(new Object())
  arktest.assertTrue(c.res == 1)
}

```

#### 执行日志

```text
开始使用 es2panda 编译 /mnt/d/work/spec/semantics15/ets_cases/Semantic_Rules/15_11_overload_resolution/compile-pass/SEM_15_11_047_PASS_ARCHIVE_parent_static_type_keeps_parent_generic.ets...
编译 /mnt/d/work/spec/semantics15/ets_cases/Semantic_Rules/15_11_overload_resolution/compile-pass/SEM_15_11_047_PASS_ARCHIVE_parent_static_type_keeps_parent_generic.ets 成功。
开始将 SEM_15_11_047_PASS_ARCHIVE_parent_static_type_keeps_parent_generic.abc 反汇编为 SEM_15_11_047_PASS_ARCHIVE_parent_static_type_keeps_parent_generic.txt...
反汇编 SEM_15_11_047_PASS_ARCHIVE_parent_static_type_keeps_parent_generic.abc 成功。
开始使用 ark 执行 SEM_15_11_047_PASS_ARCHIVE_parent_static_type_keeps_parent_generic.abc...
expected true but was false
Unhandled exception: std.core.AssertionError
AssertionError: expected true but was false
	at std.core.AssertionError.<ctor> (Errors.ets:37:0)
	at std.testing.arktest.failingAssertion (arktest.ets:56:0)
	at std.testing.arktest.assertCommon (arktest.ets:43:0)
	at std.testing.arktest.assertTrue (arktest.ets:68:0)
	at SEM_15_11_047_PASS_ARCHIVE_parent_static_type_keeps_parent_generic.ETSGLOBAL.main (SEM_15_11_047_PASS_ARCHIVE_parent_static_type_keeps_parent_generic.ets:29:0)

执行 SEM_15_11_047_PASS_ARCHIVE_parent_static_type_keeps_parent_generic.abc 失败，退出。

```

### SEM_15_11_060_FAIL_ARCHIVE_static_method_not_inherited_for_overload

- 章节：`15_11_overload_resolution`
- 用例类型：`compile-fail`
- 期望：`compile-fail`
- 实际退出码：`0`
- 判定：`UNEXPECTED_PASS`
- 源码路径：`ets_cases/Semantic_Rules/15_11_overload_resolution/compile-fail/SEM_15_11_060_FAIL_ARCHIVE_static_method_not_inherited_for_overload.ets`
- 日志路径：`test_reports/20260610_120914/logs/15_11_overload_resolution__compile-fail__SEM_15_11_060_FAIL_ARCHIVE_static_method_not_inherited_for_overload.log`

#### 用例解释

该归档用例验证 class static overload set 是否只包含当前类直接定义的 static 方法。`Derived.select(26)` 按设计不应回退到父类 static `select(int)`，所以预期编译失败；实际编译并运行成功。

#### Java / Swift 对比表现

- Java：静态方法可以通过子类名访问继承来的父类 static 方法，`Derived.select(26)` 通常可解析到 `Base.select(int)`；这点和该 ArkTS 用例的预期不同。
- Swift：类型方法是否继承取决于 `class`/`static` 等声明形式；一般不会把“仅当前类直接定义的方法”作为所有静态查找的通用规则，需要按具体声明判断。

#### 测试设计

```markdown
| SEM_15_11_058_FAIL_ARCHIVE_union_common_member_overloaded | 归档吸纳：union common member overloaded。来源 `Overloading\compile-fail\OVERLOAD_FAIL_017_union_common_member_overloaded.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-fail |
| SEM_15_11_059_FAIL_ARCHIVE_receiver_overload_method_call | 归档吸纳：receiver overload method call。来源 `Overloading\compile-fail\OVERLOAD_FAIL_018_receiver_overload_method_call.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-fail |
| SEM_15_11_060_FAIL_ARCHIVE_static_method_not_inherited_for_overload | 归档吸纳：static method not inherited for overload。来源 `Overloading\compile-fail\OVERLOAD_FAIL_026_static_method_not_inherited_for_overload.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-fail |
| SEM_15_11_061_FAIL_ARCHIVE_receiver_same_name_instance_method | 归档吸纳：receiver same name instance method。来源 `Overloading\compile-fail\OVERLOAD_FAIL_027_receiver_same_name_instance_method.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-fail |
| SEM_15_11_062_PASS_ARCHIVE_subclass_reorders_explicit_overload | 归档吸纳：subclass reorders explicit overload。来源 `Overloading\compile-pass\OVERLOAD_PASS_009_subclass_reorders_explicit_overload.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |
```

#### 用例代码

```typescript
/*
 * @id SEM_15_11_060_FAIL_ARCHIVE_static_method_not_inherited_for_overload
 * @expect compile-fail
 * @section 15.11
 * @design 归档吸纳：static method not inherited for overload。来源 `Overloading\compile-fail\OVERLOAD_FAIL_026_static_method_not_inherited_for_overload.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。
 * @source D:\work\spec\arkts-spec\SEMANTICS\ets_cases\Overloading\compile-fail\OVERLOAD_FAIL_026_static_method_not_inherited_for_overload.ets
 */

class OverloadFail026Base {
  static select(p: int): string {
    return 'base-int'
  }
}

class OverloadFail026Derived extends OverloadFail026Base {
  static select(p: string): string {
    return 'derived-string'
  }
}

// KNOWN_ISSUE: spec expects no fallback to inherited static method because the static overload set uses only methods directly defined in the class; current WSL compiler resolves the base static method and passes.
let overloadFail026Value: string = OverloadFail026Derived.select(26)

```

#### 执行日志

```text
开始使用 es2panda 编译 /mnt/d/work/spec/semantics15/ets_cases/Semantic_Rules/15_11_overload_resolution/compile-fail/SEM_15_11_060_FAIL_ARCHIVE_static_method_not_inherited_for_overload.ets...
编译 /mnt/d/work/spec/semantics15/ets_cases/Semantic_Rules/15_11_overload_resolution/compile-fail/SEM_15_11_060_FAIL_ARCHIVE_static_method_not_inherited_for_overload.ets 成功。
开始将 SEM_15_11_060_FAIL_ARCHIVE_static_method_not_inherited_for_overload.abc 反汇编为 SEM_15_11_060_FAIL_ARCHIVE_static_method_not_inherited_for_overload.txt...
反汇编 SEM_15_11_060_FAIL_ARCHIVE_static_method_not_inherited_for_overload.abc 成功。
开始使用 ark 执行 SEM_15_11_060_FAIL_ARCHIVE_static_method_not_inherited_for_overload.abc...
执行 SEM_15_11_060_FAIL_ARCHIVE_static_method_not_inherited_for_overload.abc 成功。

```

### SEM_15_11_062_PASS_ARCHIVE_subclass_reorders_explicit_overload

- 章节：`15_11_overload_resolution`
- 用例类型：`compile-pass`
- 期望：`compile-pass`
- 实际退出码：`1`
- 判定：`UNEXPECTED_FAIL`
- 源码路径：`ets_cases/Semantic_Rules/15_11_overload_resolution/compile-pass/SEM_15_11_062_PASS_ARCHIVE_subclass_reorders_explicit_overload.ets`
- 日志路径：`test_reports/20260610_120914/logs/15_11_overload_resolution__compile-pass__SEM_15_11_062_PASS_ARCHIVE_subclass_reorders_explicit_overload.log`

#### 用例解释

该归档用例验证子类重新声明 overload 顺序后，父类声明 receiver 仍应按父类 overload set 解析。预期 `b.pick(9)` 返回 `base-number`；实际返回子类 overload 结果。日志关键现象：`expected equality failed: 'derived-int' === 'base-number'`。

#### Java / Swift 对比表现

- Java：overload 选择在编译期按 receiver 的声明静态类型决定；子类新增 overload 不会因为实际对象是子类就参与 `Base` 变量上的重载选择，只有同签名 override 才会动态派发。
- Swift：候选方法集合也来自静态类型；通过 `Base` 类型变量调用时，子类新增 overload 不参与选择，除非调用点经过显式向下转换。

#### 测试设计

```markdown
| SEM_15_11_060_FAIL_ARCHIVE_static_method_not_inherited_for_overload | 归档吸纳：static method not inherited for overload。来源 `Overloading\compile-fail\OVERLOAD_FAIL_026_static_method_not_inherited_for_overload.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-fail |
| SEM_15_11_061_FAIL_ARCHIVE_receiver_same_name_instance_method | 归档吸纳：receiver same name instance method。来源 `Overloading\compile-fail\OVERLOAD_FAIL_027_receiver_same_name_instance_method.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-fail |
| SEM_15_11_062_PASS_ARCHIVE_subclass_reorders_explicit_overload | 归档吸纳：subclass reorders explicit overload。来源 `Overloading\compile-pass\OVERLOAD_PASS_009_subclass_reorders_explicit_overload.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |
| SEM_15_11_063_PASS_ARCHIVE_receiver_function_overload_as_function | 归档吸纳：receiver function overload as function。来源 `Overloading\compile-pass\OVERLOAD_PASS_012_receiver_function_overload_as_function.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |
| SEM_15_11_064_PASS_ARCHIVE_overload_set_warning_unreachable | 归档吸纳：overload set warning unreachable。来源 `Overloading\compile-pass\OVERLOAD_PASS_017_overload_set_warning_unreachable.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |
```

#### 用例代码

```typescript
/*
 * @id SEM_15_11_062_PASS_ARCHIVE_subclass_reorders_explicit_overload
 * @expect compile-pass
 * @section 15.11
 * @design 归档吸纳：subclass reorders explicit overload。来源 `Overloading\compile-pass\OVERLOAD_PASS_009_subclass_reorders_explicit_overload.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。
 * @source D:\work\spec\arkts-spec\SEMANTICS\ets_cases\Overloading\compile-pass\OVERLOAD_PASS_009_subclass_reorders_explicit_overload.ets
 */

class OverloadPass009Base {
  overload pick { pickNumber, pickString }

  pickNumber(p: number): string {
    return 'base-number'
  }

  pickString(p: string): string {
    return 'base-string'
  }
}

class OverloadPass009Derived extends OverloadPass009Base {
  pickInt(p: int): string {
    return 'derived-int'
  }

  overload pick { pickInt, pickNumber, pickString }
}

function main(): void {
  let d: OverloadPass009Derived = new OverloadPass009Derived()
  let b: OverloadPass009Base = d
  arktest.assertEQ(d.pick(9), 'derived-int')
  arktest.assertEQ(b.pick(9), 'base-number')
}

```

#### 执行日志

```text
开始使用 es2panda 编译 /mnt/d/work/spec/semantics15/ets_cases/Semantic_Rules/15_11_overload_resolution/compile-pass/SEM_15_11_062_PASS_ARCHIVE_subclass_reorders_explicit_overload.ets...
编译 /mnt/d/work/spec/semantics15/ets_cases/Semantic_Rules/15_11_overload_resolution/compile-pass/SEM_15_11_062_PASS_ARCHIVE_subclass_reorders_explicit_overload.ets 成功。
开始将 SEM_15_11_062_PASS_ARCHIVE_subclass_reorders_explicit_overload.abc 反汇编为 SEM_15_11_062_PASS_ARCHIVE_subclass_reorders_explicit_overload.txt...
反汇编 SEM_15_11_062_PASS_ARCHIVE_subclass_reorders_explicit_overload.abc 成功。
开始使用 ark 执行 SEM_15_11_062_PASS_ARCHIVE_subclass_reorders_explicit_overload.abc...
expected equality failed: 'derived-int' === 'base-number'
Unhandled exception: std.core.AssertionError
AssertionError: expected equality failed: 'derived-int' === 'base-number'
	at std.core.AssertionError.<ctor> (Errors.ets:37:0)
	at std.testing.arktest.failingAssertion (arktest.ets:56:0)
	at std.testing.arktest.assertCommon (arktest.ets:43:0)
	at std.testing.arktest.assertEQ (arktest.ets:93:0)
	at SEM_15_11_062_PASS_ARCHIVE_subclass_reorders_explicit_overload.ETSGLOBAL.main (SEM_15_11_062_PASS_ARCHIVE_subclass_reorders_explicit_overload.ets:33:0)

执行 SEM_15_11_062_PASS_ARCHIVE_subclass_reorders_explicit_overload.abc 失败，退出。

```

### SEM_15_11_073_PASS_ARCHIVE_declared_receiver_type_function_body

- 章节：`15_11_overload_resolution`
- 用例类型：`compile-pass`
- 期望：`compile-pass`
- 实际退出码：`1`
- 判定：`UNEXPECTED_FAIL`
- 源码路径：`ets_cases/Semantic_Rules/15_11_overload_resolution/compile-pass/SEM_15_11_073_PASS_ARCHIVE_declared_receiver_type_function_body.ets`
- 日志路径：`test_reports/20260610_120914/logs/15_11_overload_resolution__compile-pass__SEM_15_11_073_PASS_ARCHIVE_declared_receiver_type_function_body.log`

#### 用例解释

该归档用例复现函数体内父类声明 receiver 的 overload 解析问题。`base` 声明为父类、实际指向子类，预期按父类 overload set 返回 `base-number`；实际选择子类 `pickInt`。日志关键现象：`expected equality failed: 'derived-int' === 'base-number'`。

#### Java / Swift 对比表现

- Java：overload 选择在编译期按 receiver 的声明静态类型决定；子类新增 overload 不会因为实际对象是子类就参与 `Base` 变量上的重载选择，只有同签名 override 才会动态派发。
- Swift：候选方法集合也来自静态类型；通过 `Base` 类型变量调用时，子类新增 overload 不参与选择，除非调用点经过显式向下转换。

#### 测试设计

```markdown
| SEM_15_11_071_PASS_ARCHIVE_direct_supertypes_only | 归档吸纳：direct supertypes only。来源 `Overloading\compile-pass\OVERLOAD_PASS_025_direct_supertypes_only.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |
| SEM_15_11_072_PASS_ARCHIVE_declared_receiver_type_top_level | 归档吸纳：declared receiver type top level。来源 `Overloading\compile-pass\OVERLOAD_PASS_026_declared_receiver_type_top_level.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |
| SEM_15_11_073_PASS_ARCHIVE_declared_receiver_type_function_body | 归档吸纳：declared receiver type function body。来源 `Overloading\compile-pass\OVERLOAD_PASS_027_declared_receiver_type_function_body.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。 | compile-pass |

```

#### 用例代码

```typescript
/*
 * @id SEM_15_11_073_PASS_ARCHIVE_declared_receiver_type_function_body
 * @expect compile-pass
 * @section 15.11
 * @design 归档吸纳：declared receiver type function body。来源 `Overloading\compile-pass\OVERLOAD_PASS_027_declared_receiver_type_function_body.ets`；用于补充 ArkTS overload / overload resolution / effective signature 覆盖。
 * @source D:\work\spec\arkts-spec\SEMANTICS\ets_cases\Overloading\compile-pass\OVERLOAD_PASS_027_declared_receiver_type_function_body.ets
 */

class OverloadPass027Base {
  overload pick { pickNumber, pickString }

  pickNumber(p: number): string {
    return 'base-number'
  }

  pickString(p: string): string {
    return 'base-string'
  }
}

class OverloadPass027Derived extends OverloadPass027Base {
  pickInt(p: int): string {
    return 'derived-int'
  }

  overload pick { pickInt, pickNumber, pickString }
}

function main(): void {
  let derived: OverloadPass027Derived = new OverloadPass027Derived()
  let base: OverloadPass027Base = derived

  arktest.assertEQ(derived.pick(27), 'derived-int')

  // KNOWN_ISSUE: mainstream static language expectation is to use the declared receiver type
  // OverloadPass027Base for overload resolution, so this should select pickNumber(number).
  arktest.assertEQ(base.pick(27), 'base-number')
}

```

#### 执行日志

```text
开始使用 es2panda 编译 /mnt/d/work/spec/semantics15/ets_cases/Semantic_Rules/15_11_overload_resolution/compile-pass/SEM_15_11_073_PASS_ARCHIVE_declared_receiver_type_function_body.ets...
编译 /mnt/d/work/spec/semantics15/ets_cases/Semantic_Rules/15_11_overload_resolution/compile-pass/SEM_15_11_073_PASS_ARCHIVE_declared_receiver_type_function_body.ets 成功。
开始将 SEM_15_11_073_PASS_ARCHIVE_declared_receiver_type_function_body.abc 反汇编为 SEM_15_11_073_PASS_ARCHIVE_declared_receiver_type_function_body.txt...
反汇编 SEM_15_11_073_PASS_ARCHIVE_declared_receiver_type_function_body.abc 成功。
开始使用 ark 执行 SEM_15_11_073_PASS_ARCHIVE_declared_receiver_type_function_body.abc...
expected equality failed: 'derived-int' === 'base-number'
Unhandled exception: std.core.AssertionError
AssertionError: expected equality failed: 'derived-int' === 'base-number'
	at std.core.AssertionError.<ctor> (Errors.ets:37:0)
	at std.testing.arktest.failingAssertion (arktest.ets:56:0)
	at std.testing.arktest.assertCommon (arktest.ets:43:0)
	at std.testing.arktest.assertEQ (arktest.ets:93:0)
	at SEM_15_11_073_PASS_ARCHIVE_declared_receiver_type_function_body.ETSGLOBAL.main (SEM_15_11_073_PASS_ARCHIVE_declared_receiver_type_function_body.ets:37:0)

执行 SEM_15_11_073_PASS_ARCHIVE_declared_receiver_type_function_body.abc 失败，退出。

```
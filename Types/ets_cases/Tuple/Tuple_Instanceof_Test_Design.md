# Tuple instanceof 测试设计补充

## 放置位置

本组用例放在 `Types/ets_cases` 下，而不是 `SEMANTICS` 下。

原因：

- tuple 是 ArkTS 类型系统中的独立类型特性。
- 该问题核心是 tuple 前缀子类型关系与 `instanceof` 类型判断。
- `Types/` 目录已有 `ArkTS_Static_Tuple_Types_Documentation.md` 和类型系统专项 `ets_cases` 结构。

## 问题背景

ArkTS 静态规范规定，tuple 支持前缀子类型关系：

```text
[number, number] <: [number]
```

`instanceof` 的判断依据是实际类型是否为目标类型的子类型。因此：

```ts
let t: [number, number] = [1, 2]
t instanceof [number]         // true
t instanceof [number, number] // true
```

当代码先判断 `[number]`，再判断 `[number, number]` 时，`[1, 2]` 会先进入 `[number]` 分支。这是分支顺序导致的结果，需要测试明确锁定。

## 新增用例

### compile-pass

```text
Types/ets_cases/Tuple/compile-pass/TUPLE_PASS_001_instanceof_prefix_parent_true.ets
Types/ets_cases/Tuple/compile-pass/TUPLE_PASS_002_instanceof_exact_true.ets
Types/ets_cases/Tuple/compile-pass/TUPLE_PASS_003_instanceof_reverse_false.ets
Types/ets_cases/Tuple/compile-pass/TUPLE_PASS_004_instanceof_element_type_false.ets
Types/ets_cases/Tuple/compile-pass/TUPLE_PASS_005_instanceof_broad_first_branch.ets
Types/ets_cases/Tuple/compile-pass/TUPLE_PASS_006_instanceof_specific_first_branch.ets
Types/ets_cases/Tuple/compile-pass/TUPLE_PASS_007_instanceof_length_guard.ets
```

### runtime

```text
Types/ets_cases/Tuple/runtime/TUPLE_RT_001_instanceof_prefix_parent_true.ets
Types/ets_cases/Tuple/runtime/TUPLE_RT_002_instanceof_exact_true.ets
Types/ets_cases/Tuple/runtime/TUPLE_RT_003_instanceof_branch_order.ets
Types/ets_cases/Tuple/runtime/TUPLE_RT_004_instanceof_length_guard.ets
Types/ets_cases/Tuple/runtime/TUPLE_RT_005_instanceof_element_type_false.ets
```

## 覆盖点

- `[number, number] instanceof [number]` 返回 `true`。
- `[number, number] instanceof [number, number]` 返回 `true`。
- `[number] instanceof [number, number]` 返回 `false`。
- `[number, string] instanceof [number, number]` 返回 `false`。
- 宽 tuple 类型分支在前时，会先进入 `[number]` 分支。
- 更具体 tuple 类型分支在前时，会进入 `[number, number]` 分支。
- 如需精确长度判断，应结合 `length` 进行保护。

## 当前验证发现

新增用例拷贝到 WSL 后使用 `/home/xhl/arkcompiler/test/run.sh` 验证。

临时验证目录：

```text
/home/xhl/arkcompiler/test/tuple_instanceof_cases
```

已发现当前实现存在一个额外问题：

```text
TUPLE_PASS_004_instanceof_element_type_false.ets
```

编译期输出：

```text
Warning W1001506: the value of the instanceof expression is known at compile-time as false
```

但运行期断言失败：

```text
expected false but was true
```

这说明编译期能够判断 `[number, string] instanceof [number, number]` 应为 `false`，但运行期实际返回 `true`。该现象表明 tuple `instanceof` 的运行时检查可能未正确校验元素类型。

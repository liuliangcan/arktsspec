# ArkTS 第 15 章语义规则测试设计

规范来源：`../15-semantic-rules.md`

本目录按第 15 章的章节粒度组织测试设计。每个章节一个目录，每个目录下维护一个 `TEST_DESIGN.md`。

文档语言以中文为主；用例 ID 保留英文编号，便于后续生成 `.ets` 测试文件和自动化筛选。

## 目录结构

| 章节 | 目录 |
|---|---|
| 15.1 语义基础 | `15_01_semantic_essentials/` |
| 15.2 子类型关系 | `15_02_subtyping/` |
| 15.3 类型同一性 | `15_03_type_identity/` |
| 15.4 可赋值性 | `15_04_assignability/` |
| 15.5 不变、协变、逆变 | `15_05_variance/` |
| 15.6 调用参数兼容性 | `15_06_call_arguments/` |
| 15.7 类型推断 | `15_07_type_inference/` |
| 15.8 智能转换和智能类型 | `15_08_smart_casts/` |
| 15.9 重写 | `15_09_overriding/` |
| 15.10 重载 | `15_10_overloading/` |
| 15.11 重载决议 | `15_11_overload_resolution/` |
| 15.12 类型擦除 | `15_12_type_erasure/` |
| 15.13 静态初始化 | `15_13_static_initialization/` |
| 15.14 兼容性特性 | `15_14_compatibility_features/` |

## 用例命名建议

```text
SEM_15_08_PASS_001_instanceof_function_scope.ets
SEM_15_08_FAIL_001_reassignment_kills_smart_type.ets
SEM_15_11_RT_001_first_match_order.ets
SEM_15_11_WARN_001_unreachable_overload.ets
```

## 预期结果类型

| 类型 | 含义 |
|---|---|
| `compile-pass` | 源码必须编译通过。 |
| `compile-fail` | 源码必须编译失败。 |
| `compile-warn` | 源码必须编译通过，并产生指定告警。 |
| `runtime` | 源码必须编译通过，运行输出或动态分派结果符合预期。 |

## 通用覆盖要求

涉及智能类型、赋值兼容、调用参数、返回类型推断、重载决议、静态初始化或 truthiness 的规则，应尽量包含以下配对场景：

| 场景 | 测试重点 |
|---|---|
| 函数局部正例 | 局部变量被缩窄后立即使用。 |
| 全局/字段反例 | 全局变量或字段缩窄后不应被错误地认为稳定。 |
| 本地副本正例 | 先把全局变量或字段复制到局部变量，再进行缩窄。 |
| 重新赋值反例 | 缩窄后重新赋值会使智能类型失效。 |
| 副作用反例 | 函数调用或闭包可能修改被缩窄的值。 |

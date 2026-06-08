# Callable Types with `$_instantiate` 验证报告

## 验证环境

- 用例目录：`EXPERIMENTTAL/ets_cases/CallableInstantiate`
- WSL 拷贝目录：`/home/xhl/arkcompiler/test/callable_ets_cases`
- 执行脚本：`EXPERIMENTTAL/run_callable_cases_wsl.sh`
- 汇总文件：`/home/xhl/arkcompiler/test/callable_ets_cases/callable_run_summary.tsv`

## 验证结果

```text
TOTAL=32
MATCH=29
MISMATCH=3
runtime: total=8, match=8, mismatch=0
compile-pass: total=11, match=10, mismatch=1
compile-fail: total=13, match=11, mismatch=2
```

## 不一致用例

```text
CALLABLE_FAIL_012_factory_with_parameter.ets
CALLABLE_FAIL_013_child_does_not_inherit_base_instantiate.ets
CALLABLE_PASS_007_no_default_ctor_optional_factory.ets
```

## 问题分析

`CALLABLE_FAIL_012_factory_with_parameter.ets`：
`$_instantiate` 用于 type call expression 时，第一参数必须是返回当前 class type 的无参函数类型。当前用例第一参数是 `(value: int) => CallableFail012`，预期编译失败，但实际编译运行成功，说明 factory 参数形态检查可能不足。

`CALLABLE_FAIL_013_child_does_not_inherit_base_instantiate.ets`：
父类 static `$_instantiate` 不应被子类继承，子类未声明自己的 static `$_instantiate` 时不应 callable。当前用例实际编译运行成功，说明 callable 判定可能错误沿继承链查找父类 static `$_instantiate`。

`CALLABLE_PASS_007_no_default_ctor_optional_factory.ets`：
规范说明，当 `$_instantiate` 的 factory 参数是 optional 并提供默认实现时，type call expression 使用默认 factory；即使类没有无参构造器，只要默认 factory 显式调用带参构造器，也应允许。当前实际编译失败，说明实现可能仍错误要求类存在无参构造器。

## 已添加 `@expect-error` 标签的用例

```text
CALLABLE_FAIL_012_factory_with_parameter.ets
```

已在用例文件首行添加：

```ts
// @expect-error: Expected wrong $_instantiate factory parameter; first parameter must be a parameterless function returning the declaring class type. Known issue: current toolchain compiles successfully, pending developer feedback.
```

```text
CALLABLE_FAIL_013_child_does_not_inherit_base_instantiate.ets
```

已在用例文件首行添加：

```ts
// @expect-error: Expected CallableFail013Child is not callable; static $_instantiate is not inherited from superclass. Known issue: current toolchain compiles successfully, pending developer feedback.
```

## 未添加 `@expect-error` 的失败用例

```text
CALLABLE_PASS_007_no_default_ctor_optional_factory.ets
```

该用例按规范预期应编译运行成功，当前实际编译失败，因此不应添加 `@expect-error`。该问题应作为“预期成功但实现错误拒绝”的缺陷反馈。

## WSL 实际报错信息

以下信息来自 `/home/xhl/arkcompiler/test/callable_ets_cases/compile-fail/*.ets.log`：

| 用例 | WSL 实际结果 / 报错信息 |
| --- | --- |
| `CALLABLE_FAIL_001_non_callable_class_type_call.ets` | `ESE0172 No static $_invoke method and static $_instantiate method in CallableFail001. CallableFail001() is not allowed.` |
| `CALLABLE_FAIL_002_invoke_and_instantiate_both_defined.ets` | `ESE0221 Static $_invoke method and static $_instantiate method both exist in class/interface CallableFail002 is not allowed.` |
| `CALLABLE_FAIL_003_wrong_factory_first_parameter.ets` | `ESE0127 No matching call signature for $_instantiate((() => CallableFail003))` |
| `CALLABLE_FAIL_004_factory_returns_other_type.ets` | `ESE0091 Type 'CallableFail004' is not compatible with the enclosing method's return type 'CallableFail004Other'` |
| `CALLABLE_FAIL_005_no_default_constructor_auto_factory.ets` | `ESE0127 No matching construct signature for CallableFail005()` |
| `CALLABLE_FAIL_006_same_params_different_return.ets` | `ESE0130 Function $_instantiate is already declared.` |
| `CALLABLE_FAIL_007_instance_instantiate_not_callable.ets` | `ESE0172 No static $_invoke method and static $_instantiate method in CallableFail007. CallableFail007() is not allowed.` |
| `CALLABLE_FAIL_008_generic_class_instantiate_forbidden.ets` | `ESE170021 Static members cannot reference class type parameters 'T'` |
| `CALLABLE_FAIL_009_missing_extra_argument.ets` | `ESE0124 Expected 2 arguments, got 1.` |
| `CALLABLE_FAIL_010_extra_argument_type_mismatch.ets` | `ESE0046 Type 'Int' is not compatible with type 'String' at index 2` |
| `CALLABLE_FAIL_011_explicit_call_missing_factory.ets` | `ESE0124 Expected 1 arguments, got 0.` |
| `CALLABLE_FAIL_012_factory_with_parameter.ets` | 预期编译失败，实际编译运行成功。已标记 known issue，待反馈开发。 |
| `CALLABLE_FAIL_013_child_does_not_inherit_base_instantiate.ets` | 预期编译失败，实际编译运行成功。已标记 known issue，待反馈开发。 |

## 当前待反馈开发

```text
CALLABLE_FAIL_012_factory_with_parameter.ets
CALLABLE_FAIL_013_child_does_not_inherit_base_instantiate.ets
CALLABLE_PASS_007_no_default_ctor_optional_factory.ets
```

其中 `CALLABLE_FAIL_012_factory_with_parameter.ets` 和 `CALLABLE_FAIL_013_child_does_not_inherit_base_instantiate.ets` 是“预期编译失败，实际编译成功”，没有 WSL 实际编译错误信息。用例首行已使用 `Known issue: current toolchain compiles successfully, pending developer feedback.` 标记。

`CALLABLE_PASS_007_no_default_ctor_optional_factory.ets` 是“预期编译成功，实际编译失败”，其 WSL 实际报错如下：

```text
Semantic error ESE0124: Expected 1 arguments, got 0.
Semantic error ESE0127: No matching construct signature for CALLABLE_PASS_007_no_default_ctor_optional_factory.CallablePass007()
[CALLABLE_PASS_007_no_default_ctor_optional_factory.ets:14:28] Semantic error ESE0127: No matching call signature for $_instantiate(...)
[CALLABLE_PASS_007_no_default_ctor_optional_factory.ets:14:28] Semantic error ESE0046: Type '(() => *ERROR_TYPE*)' is not compatible with type '((() => CallablePass007))|undefined' at index 1
```

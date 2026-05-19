# Callable Types with `$_instantiate` 验证报告

## 验证环境

- 用例目录：`EXPERIMENTTAL/ets_cases`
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
// @expect-error: Wrong $_instantiate factory parameter; the first parameter for type call must be a parameterless function returning the declaring class type (known issue: current toolchain compiles successfully)
```

```text
CALLABLE_FAIL_013_child_does_not_inherit_base_instantiate.ets
```

已在用例文件首行添加：

```ts
// @expect-error: Type CallableFail013Child is not callable; static $_instantiate is not inherited from superclass (known issue: current toolchain compiles successfully)
```

## 未添加 `@expect-error` 的失败用例

```text
CALLABLE_PASS_007_no_default_ctor_optional_factory.ets
```

该用例按规范预期应编译运行成功，当前实际编译失败，因此不应添加 `@expect-error`。该问题应作为“预期成功但实现错误拒绝”的缺陷反馈。

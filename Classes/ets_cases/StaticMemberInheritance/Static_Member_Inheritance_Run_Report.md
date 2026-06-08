# 静态成员继承链截断验证报告

## 验证环境

- 用例目录：`Classes/ets_cases/StaticMemberInheritance`
- WSL 拷贝目录：`/home/xhl/arkcompiler/test/static_member_ets_cases`
- 执行脚本：`Classes/run_static_member_cases_wsl.sh`
- 汇总文件：`/home/xhl/arkcompiler/test/static_member_ets_cases/static_member_run_summary.tsv`

## 验证结果

```text
TOTAL=21
MATCH=19
MISMATCH=2
runtime: total=4, match=4, mismatch=0
compile-pass: total=8, match=8, mismatch=0
compile-fail: total=9, match=7, mismatch=2
```

## 不一致用例

```text
STATIC_FAIL_005_child_static_no_fallback_to_base_signature.ets
STATIC_FAIL_006_static_overload_set_excludes_base.ets
```

## 问题分析

按照 ArkTS 静态语言规范，父类声明的 static members 不会被子类继承；子类静态方法调用解析时，不应沿继承链回退到父类同名 static method。

当前两个 compile-fail 用例实际编译运行成功，说明当前实现可能在子类同名 static method 不匹配时继续查找父类 static method，导致父类 static method 被错误纳入子类调用解析范围。

该行为会破坏静态成员继承链截断规则，也会影响 static method overload set 的边界。

## 待反馈开发用例

```text
STATIC_FAIL_005_child_static_no_fallback_to_base_signature.ets
```

当前状态：失败，待反馈开发人员。

问题描述：该用例预期编译失败，但实际编译运行成功。子类 `StaticFail005Child` 只声明了 `static foo(p: string)`，调用 `StaticFail005Child.foo()` 时不应匹配父类 `StaticFail005Base.foo()`。实际编译成功说明当前实现可能在子类 static 方法匹配失败后错误沿继承链查找父类 static 方法。

规范依据：`spec/classes.md` 中 `Static Methods` 章节明确说明 static methods are not inherited from superclasses，并给出 `Derived.foo()` 在子类仅声明 `foo(p: string)` 时应为 compile-time error 的示例。

已在用例文件首行添加：

```ts
// @expect-error: Expected no matching call signature for foo(); static methods are not inherited from superclasses. Known issue: current toolchain compiles successfully, pending developer feedback.
```

```text
STATIC_FAIL_006_static_overload_set_excludes_base.ets
```

当前状态：失败，待反馈开发人员。

问题描述：该用例预期编译失败，但实际编译运行成功。子类 `StaticFail006Child` 只声明了 `static foo(p: string)`，调用 `StaticFail006Child.foo(1)` 时不应匹配父类 `StaticFail006Base.foo(p: int)`。实际编译成功说明当前实现可能错误地把父类 static method 纳入子类 static overload set。

已在用例文件首行添加：

```ts
// @expect-error: Expected no matching call signature for foo(Int); static method overload set must exclude superclass static methods. Known issue: current toolchain compiles successfully, pending developer feedback.
```

## WSL 实际报错信息

以下信息来自 `/home/xhl/arkcompiler/test/static_member_ets_cases/compile-fail/*.ets.log`：

| 用例 | WSL 实际结果 / 报错信息 |
| --- | --- |
| `STATIC_FAIL_001_child_cannot_call_base_static_method.ets` | `ESE696291 Class static member foo must be accessed with the class name StaticFail001Base qualification only.` |
| `STATIC_FAIL_002_child_cannot_access_base_static_field.ets` | `ESE696291 Class static member value must be accessed with the class name StaticFail002Base qualification only.` |
| `STATIC_FAIL_003_child_cannot_access_base_static_accessor.ets` | `ESE696291 Class static member value must be accessed with the class name StaticFail003Base qualification only.` |
| `STATIC_FAIL_004_leaf_cannot_call_root_static_method.ets` | `ESE696291 Class static member foo must be accessed with the class name StaticFail004Root qualification only.` |
| `STATIC_FAIL_005_child_static_no_fallback_to_base_signature.ets` | 预期编译失败，实际编译运行成功。已标记 known issue，待反馈开发。 |
| `STATIC_FAIL_006_static_overload_set_excludes_base.ets` | 预期编译失败，实际编译运行成功。已标记 known issue，待反馈开发。 |
| `STATIC_FAIL_007_static_override_modifier_forbidden.ets` | `ESE0077 Invalid method modifier(s): a static method can't have abstract, final or override modifier.` |
| `STATIC_FAIL_008_static_method_cannot_use_this.ets` | `ESE0202 'this' cannot be referenced from a static context` |
| `STATIC_FAIL_009_static_method_cannot_use_super.ets` | `ESE0202 'super' cannot be referenced from a static context` |

## 当前待反馈开发

```text
STATIC_FAIL_005_child_static_no_fallback_to_base_signature.ets
STATIC_FAIL_006_static_overload_set_excludes_base.ets
```

这两个用例均属于“预期编译失败，实际编译成功”，因此没有 WSL 实际编译错误信息。用例首行已使用 `Known issue: current toolchain compiles successfully, pending developer feedback.` 标记。

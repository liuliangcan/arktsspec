# DCR_KNOWN_ISSUE_001：注解字段默认值引用 const 常量被拒绝

## 问题摘要

注解字段默认值使用 `const int` 常量引用时，当前编译器输出 `ESE0012 Invalid value for annotation field, expected a constant literal`。

疑点在于：`spec/annotations.md` 中描述注解字段默认值应为 `constant expression`，而 `spec/expressions.md` 中 `constant expression` 包含可在编译期求值的常量表达式。当前实现提示 `constant literal`，限制范围看起来比规范文字更窄。

## 用例位置

```text
C:\Users\Administrator\Desktop\arkts-spec\SEMANTICS\ets_cases\DeclarationContextResolution\known-issues\DCR_KNOWN_ISSUE_001_annotation_const_default_rejected.ets
```

依赖模块：

```text
C:\Users\Administrator\Desktop\arkts-spec\SEMANTICS\ets_cases\DeclarationContextResolution\modules\dcr_annotation_defaults.ets
C:\Users\Administrator\Desktop\arkts-spec\SEMANTICS\ets_cases\DeclarationContextResolution\modules\dcr_const.ets
```

## 复现代码

```ts
// modules/dcr_const.ets
export const DCR_ANNOTATION_CONST_VALUE: int = 7
```

```ts
// modules/dcr_annotation_defaults.ets
import { DCR_ANNOTATION_CONST_VALUE } from "./dcr_const"

export @interface DcrAnnoConstDefault {
  value: int = DCR_ANNOTATION_CONST_VALUE
}
```

```ts
// known-issues/DCR_KNOWN_ISSUE_001_annotation_const_default_rejected.ets
import { DcrAnnoConstDefault } from "../modules/dcr_annotation_defaults"

@DcrAnnoConstDefault
class DcrKnownIssue001Class {}
```

## 实际结果

使用 `es2panda --extension=ets` 编译时，输出：

```text
[dcr_annotation_defaults.ets:9:16] Semantic error ESE0012: Invalid value for annotation field, expected a constant literal.
```

## 预期结果

需要规范/开发确认。

从当前规范文字理解，`DCR_ANNOTATION_CONST_VALUE` 是 `const int`，其 initializer 为字面量 `7`，应属于可在编译期求值的 constant expression，因此注解默认值应编译通过。

如果注解默认值设计上只允许 literal、enum member、数组 literal 等更窄范围，则应澄清 `spec/annotations.md` 中的 `constant expression` 描述，避免与 `spec/expressions.md` 的 constant expression 定义冲突。

## 规范依据

`spec/annotations.md`：

```text
The default value of an annotation field can be specified by using initializer as constant expression.
A compile-time error occurs if the value of this expression cannot be evaluated at compile time.
```

`spec/annotations.md` 对注解使用处字段值：

```text
A value for an annotation field must be a constant expression, if the field is not of an array type.
```

`spec/expressions.md`：

```text
Constant expressions are expressions with values that can be evaluated at compile time.
```

并且 constant expression 章节包含：

```text
Simple names that refer to constants declared in a surrounding block, function, method, or lambda body,
if the initializer of the referenced constant declaration is itself a constant expression.
```

## 疑点分析

当前实现报错信息是：

```text
expected a constant literal
```

而不是：

```text
expected a constant expression
```

这说明当前实现可能只接受更窄的常量字面量，而没有接受 `const` 常量引用。

该行为与 `spec/annotations.md` 的 `constant expression` 表述存在疑点。

## 影响范围

如果该行为是实现缺陷，则以下场景可能受影响：

- 注解字段默认值引用同模块 `const`。
- 注解字段默认值引用 import 的 `const`。
- 注解字段默认值使用基于 `const` 的简单编译期表达式。
- 注解使用处显式传入 `const` 常量值。

## 建议反馈结论

建议向开发/规范负责人确认：

1. ArkTS 注解字段默认值是否应支持完整 `constant expression`。
2. `const` 常量引用是否应允许作为注解字段默认值。
3. 如果不允许，是否需要将规范中 `constant expression` 澄清为 `constant literal` 或列出注解字段允许的表达式子集。
4. 如果允许，则当前实现拒绝 `const int` 常量引用应作为编译器缺陷修复。


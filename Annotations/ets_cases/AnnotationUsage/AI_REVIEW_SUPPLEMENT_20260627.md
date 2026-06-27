# ArkTS 静态注解章节 AI Review 补充说明

## 补充背景

基于 `spec/annotations.md` 对当前 `AnnotationUsage` 用例进行 review 后，发现已有用例覆盖了注解声明、字段类型、基础使用、重复注解、`@Retention`、`@Target`、导入导出和 ambient 基础场景，但以下边界点覆盖不足：

- 缺少 `@` 前缀与 `@` 后空白的语法负向。
- 缺少无字段注解省略括号的独立正向。
- 缺少注解继承禁止场景。
- 非法字段类型覆盖不完整。
- `@Target` 用于非注解声明的负向未覆盖。
- default import、export default、rename export 注解未覆盖。
- `@Target(["CLASS"])` 字符串形式与当前编译器实现不一致。
- `RUNTIME/BYTECODE` retention 隐式抽象类类型访问与当前编译器实现不一致。

## 新增用例

| ID | 类型 | 路径 | 目的 |
|---|---|---|---|
| ANNO_PASS_008 | compile-pass | `compile-pass/ANNO_PASS_008_no_parentheses_usage.ets` | 无字段注解可省略括号，覆盖 `@Anno` 形式 |
| ANNO_FAIL_015 | compile-fail | `compile-fail/ANNO_FAIL_015_missing_at_prefix.ets` | 注解使用缺少 `@` 前缀应报错 |
| ANNO_FAIL_016 | compile-fail | `compile-fail/ANNO_FAIL_016_space_after_at.ets` | `@` 与注解名之间存在空白应报错 |
| ANNO_FAIL_017 | compile-fail | `compile-fail/ANNO_FAIL_017_annotation_extends_not_supported.ets` | 注解不支持继承 |
| ANNO_FAIL_018 | compile-fail | `compile-fail/ANNO_FAIL_018_more_invalid_field_types.ets` | 补充 `Any`、`Object`、function、tuple、union、nullish 字段类型非法场景 |
| ANNO_FAIL_019 | compile-fail | `compile-fail/ANNO_FAIL_019_target_wrong_target.ets` | `@Target` 只能用于注解声明 |
| ANNO_IMPORT_FAIL_003 | compile-fail | `modules/ANNO_IMPORT_FAIL_003_default_import.ets` | default import 注解应报错 |
| ANNO_EXPORT_FAIL_001 | compile-fail | `modules/ANNO_EXPORT_FAIL_001_export_default.ets` | export default 注解应报错 |
| ANNO_EXPORT_FAIL_002 | compile-fail | `modules/ANNO_EXPORT_FAIL_002_rename_export.ets` | rename export 注解应报错 |
| ANNO_KNOWN_ISSUE_001 | known-issue | `known-issues/ANNO_KNOWN_ISSUE_001_target_string_literals.ets` | spec 示例支持 `@Target(["CLASS"])` 字符串形式，当前编译器拒绝 |
| ANNO_KNOWN_ISSUE_002 | known-issue | `known-issues/ANNO_KNOWN_ISSUE_002_runtime_annotation_type_access.ets` | spec 描述 RUNTIME/BYTECODE 注解隐式生成同名抽象类，当前编译器仍禁止将注解名作为类型 |

## Known Issue 说明

`ANNO_KNOWN_ISSUE_001_target_string_literals.ets`：

`spec/annotations.md` 的 `Target Annotation` 小节一方面描述 `@Target` 字段类型为 `AnnotationTargets[]`，另一方面示例使用字符串数组：

```ts
@Target(["FUNCTION", "CLASS_METHOD"])
@interface SpecialCall {}
```

当前编译器实际拒绝字符串数组，要求使用 `AnnotationTargets.CLASS` 等枚举成员形式。该问题应反馈为 spec/实现不一致，需要规范负责人澄清。

`ANNO_KNOWN_ISSUE_002_runtime_annotation_type_access.ets`：

`spec/annotations.md` 的 `Runtime Access to Annotations` 小节描述：对 `BYTECODE` 或 `RUNTIME` retention 的注解，会隐式声明一个同名 abstract class，字段为 `readonly`，数组字段为 `readonly array`。当前编译器对如下使用仍报错：

```ts
function use(a: RuntimeAnno): void {}
```

报错信息为：

```text
Annotations cannot be used as a type.
```

该场景不应放入普通 compile-pass，否则当前回归会失败；也不应放入 compile-fail，因为按 spec 期望应支持。当前归档为 known issue。

## 验证建议

普通 `compile-pass`、`compile-fail`、`modules` 和 `ambient` 用例继续使用 `es2panda --extension=ets` 验证。

`known-issues` 目录下用例单独验证并记录实际错误，不纳入普通通过率统计。

ambient mismatch 场景仍需使用多文件 link/arklink 流程验证，仅单文件编译不能证明声明与实现一致性检查已生效。

## 第二轮补充覆盖点

继续按 `spec/annotations.md` 对照后，新增以下用例补齐细粒度边界：

| ID | 类型 | 路径 | 目的 |
|---|---|---|---|
| ANNO_PASS_009 | compile-pass | `compile-pass/ANNO_PASS_009_getter_setter_enum_targets.ets` | 注解用于 enum、class getter、class setter |
| ANNO_PASS_010 | compile-pass | `compile-pass/ANNO_PASS_010_target_enum_getter_setter.ets` | `@Target` 限制 enum/getter/setter 后在对应位置合法使用 |
| ANNO_PASS_011 | compile-pass | `compile-pass/ANNO_PASS_011_multiple_different_annotations.ets` | 同一实体允许应用多个不同注解 |
| ANNO_FAIL_020 | compile-fail | `compile-fail/ANNO_FAIL_020_inaccessible_annotation_name.ets` | 注解名不可访问或未声明应报错 |
| ANNO_FAIL_021 | compile-fail | `compile-fail/ANNO_FAIL_021_wrong_function_postfix_target.ets` | 注解放在函数签名之后属于错误目标 |
| ANNO_FAIL_022 | compile-fail | `compile-fail/ANNO_FAIL_022_non_constant_array_element.ets` | 数组字段的元素必须是常量表达式 |
| ANNO_FAIL_023 | compile-fail | `compile-fail/ANNO_FAIL_023_extra_annotation_field.ets` | 注解使用不能提供未声明字段 |
| ANNO_FAIL_024 | compile-fail | `compile-fail/ANNO_FAIL_024_single_field_short_notation_type_mismatch.ets` | 单字段简写值类型必须匹配字段类型 |
| ANNO_FAIL_025 | compile-fail | `compile-fail/ANNO_FAIL_025_runtime_annotation_new_not_allowed.ets` | 18.6 禁止用 `new` 创建隐式注解抽象类实例 |
| ANNO_FAIL_026 | compile-fail | `compile-fail/ANNO_FAIL_026_runtime_annotation_extends_not_allowed.ets` | 18.6 禁止在 `extends` 子句中使用隐式注解抽象类 |

补充后普通编译用例统计：

```text
compile-pass: 11
compile-fail: 26
modules: 8
ambient: 6
known-issues: 2
```

18.6 中“通过 reflection library 获取注解实例”的正向运行用例暂未补充为普通 runtime case，原因见 `RUNTIME_ACCESS_REFLECTION_REVIEW.md`：当前标准库未检索到公开的 `getAnnotation(s)` 类 API。

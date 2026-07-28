# ArkTS 静态规范注解测试设计

## 规范依据

- `spec/annotations.md`：`Annotations`、`Declaring Annotations`、`Types of Annotation Fields`、`Using Annotations`、`Using Single Field Annotations`、`Exporting and Importing Annotations`、`Ambient Annotations`、`Standard Annotations`、`Retention Annotation`、`Target Annotation`、`Runtime Access to Annotations`。

## 测试范围

| 测试域 | 正向测试点 | 负向测试点 |
|---|---|---|
| 注解声明 | 顶层 `@interface`、导出注解、空注解、字段默认值 | 局部注解、重名、继承、作为类型使用、作为接口实现 |
| 注解字段类型 | 数值、布尔、字符串、枚举、数组、嵌套数组 | 类类型、对象类型、函数类型、`Any`、非常量默认值 |
| 注解使用语法 | `@Anno`、`@Anno()`、对象字面量赋值、字段顺序无关、省略默认字段 | 缺少 `@`、`@` 后有空白、缺少必填字段、非常量赋值 |
| 单字段注解 | 简写 `@Anno("x")`、对象字面量等价写法 | 字段值类型错误 |
| 使用目标 | 顶层声明、类/接口成员、类型使用位置、参数、lambda、变量 | 错误目标、重复同一注解、覆盖字段上使用注解 |
| 导入导出 | 命名导入、命名空间导入、导入后作为元注解修饰注解声明 | `import type`、默认导入/导出、重命名导入/导出、未导出元注解 |
| Ambient 注解 | `declare` 注解、导入 ambient 注解、实现完全一致 | ambient 声明与实现字段/默认值不一致 |
| 标准元注解 | `@Retention`、`@Target`、目标限制 | 非法保留策略、重复 target、元注解用于非注解声明 |
| 运行时访问 | Runtime 保留注解生成抽象类形态 | `readonly` 字段修改应失败 |

## 用例清单

| ID | 类型 | 目的 |
|---|---|---|
| ANNO_PASS_001 | compile-pass | 基础注解声明与类声明使用 |
| ANNO_PASS_002 | compile-pass | 注解字段允许类型 |
| ANNO_PASS_003 | compile-pass | 字段默认值与字段顺序无关 |
| ANNO_PASS_004 | compile-pass | 单字段注解简写 |
| ANNO_PASS_005 | compile-pass | 成员、类型使用位置、参数、lambda、变量上的注解使用 |
| ANNO_PASS_006 | compile-pass | `@Retention` 合法策略与简写形式 |
| ANNO_PASS_007 | compile-pass | `@Target` 限制注解只能用于允许上下文 |
| ANNO_IMPORT_PASS_001 | compile-pass | 命名导入注解 |
| ANNO_IMPORT_PASS_002 | compile-pass | 命名空间导入注解 |
| ANNO_IMPORT_PASS_008 | compile-pass | 命名导入注解后修饰另一个注解声明 |
| ANNO_IMPORT_PASS_009 | compile-pass | namespace 导入注解后修饰另一个注解声明 |
| ANNO_IMPORT_PASS_010 | compile-pass | namespace 导入无字段 marker 注解后修饰另一个注解声明 |
| ANNO_AMBIENT_PASS_001 | compile-pass | ambient 注解导入与使用 |
| ANNO_FAIL_001 | compile-fail | 注解不能在非顶层声明 |
| ANNO_FAIL_002 | compile-fail | 注解名与其他实体重名 |
| ANNO_FAIL_003 | compile-fail | 注解不能作为 type alias 的目标类型 |
| ANNO_FAIL_004 | compile-fail | 注解不能作为接口被 `implements` |
| ANNO_FAIL_005 | compile-fail | 非法注解字段类型 |
| ANNO_FAIL_006 | compile-fail | 字段默认值不是常量表达式 |
| ANNO_FAIL_007 | compile-fail | 缺少必填注解字段 |
| ANNO_FAIL_008 | compile-fail | 注解使用值不是常量表达式 |
| ANNO_FAIL_009 | compile-fail | 同一实体重复使用同一注解 |
| ANNO_FAIL_010 | compile-fail | 覆盖字段上使用注解 |
| ANNO_FAIL_011 | compile-fail | `@Retention` 非法策略 |
| ANNO_FAIL_012 | compile-fail | `@Retention` 用于非注解声明 |
| ANNO_FAIL_013 | compile-fail | `@Target` 中重复 target |
| ANNO_FAIL_014 | compile-fail | 注解使用位置超出 `@Target` 限制 |
| ANNO_IMPORT_FAIL_001 | compile-fail | 使用 `import type` 导入注解 |
| ANNO_IMPORT_FAIL_002 | compile-fail | 重命名导入注解 |
| ANNO_IMPORT_FAIL_005 | compile-fail | 导入元注解修饰注解声明时缺少必填字段 |
| ANNO_IMPORT_FAIL_006 | compile-fail | 同一注解声明重复使用同一个导入元注解 |
| ANNO_IMPORT_FAIL_007 | compile-fail | 导入并使用未导出的元注解 |
| ANNO_AMBIENT_BOUNDARY_001 | link/semantic boundary | ambient 注解声明与实现不一致。单文件编译可能无法发现，需要多文件 link 验证。 |

## 验证说明

负向用例使用 `@expect-error` 注释记录规范级预期错误。如果编译器输出实现相关错误码，后续可根据 WSL 实际验证日志继续回填精确错误信息。

当前实现说明：`@Target` 当前编译器接受 `AnnotationTargets` 枚举值，例如 `AnnotationTargets.CLASS`。虽然 spec 文本中也展示了字符串字面量示例，但本批正负向 `@Target` 用例采用当前编译器可接受的枚举形式。

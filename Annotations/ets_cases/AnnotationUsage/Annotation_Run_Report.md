# 注解用例编译验证报告

## 验证环境

- WSL 路径：`/home/xhl/arkcompiler/test/annotation_ets_cases`
- 编译器：`/home/xhl/arkcompiler/runtime_core/static_core/out/bin/es2panda`
- 命令形式：`es2panda <case>.ets --opt-level=2 --extension=ets`

## 汇总结果

| 分类 | 结果 |
|---|---|
| compile-pass | 10 / 10 编译通过 |
| compile-fail | 16 / 16 按预期编译失败 |
| boundary | 1 / 1 单文件编译通过；需要多文件 link/语义验证 |

## 结果说明

所有普通正向与负向用例的编译结果均符合预期。

ambient mismatch 用例被有意归类为边界验证用例：

- `ambient/ANNO_AMBIENT_BOUNDARY_001_mismatch_use.ets`

原因：规范要求 ambient 注解声明与实现注解必须完全一致，包括字段初始化。单独编译使用方文件时，编译器只看到导入声明，因此可能编译通过。该场景需要通过多文件 link 流程继续验证。

## 实现观察

- 当前编译器在用户自定义注解用于类型使用位置、局部声明或 lambda 表达式时，要求该注解带 `@Retention("SOURCE")`。
- spec 中 `@Target` 示例展示了字符串字面量形式，但当前编译器接受 `AnnotationTargets` 枚举值，例如 `AnnotationTargets.CLASS`。本批用例使用当前编译器可接受的枚举形式。

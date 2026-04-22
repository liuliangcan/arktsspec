# ArkTS 泛型使用全集场景

本目录按 ArkTS 静态规范中与泛型相关的主线能力，整理成一组便于查阅的专题文档。

## 阅读顺序

1. [ArkTS_Generics_Usage_Scenarios_Overview.md](C:/Users/Administrator/Desktop/arkts-spec/Generics/ArkTS_Generics_Usage_Scenarios_Overview.md)
2. [ArkTS_Generic_Declarations_and_Instantiation.md](C:/Users/Administrator/Desktop/arkts-spec/Generics/ArkTS_Generic_Declarations_and_Instantiation.md)
3. [ArkTS_Generic_Constraints_Defaults_and_Inference.md](C:/Users/Administrator/Desktop/arkts-spec/Generics/ArkTS_Generic_Constraints_Defaults_and_Inference.md)
4. [ArkTS_Generic_Variance_and_Subtyping.md](C:/Users/Administrator/Desktop/arkts-spec/Generics/ArkTS_Generic_Variance_and_Subtyping.md)
5. [ArkTS_Generic_Cross_Cutting_Rules.md](C:/Users/Administrator/Desktop/arkts-spec/Generics/ArkTS_Generic_Cross_Cutting_Rules.md)
6. [ArkTS_Generic_Experimental_Scenarios.md](C:/Users/Administrator/Desktop/arkts-spec/Generics/ArkTS_Generic_Experimental_Scenarios.md)

## 示例版阅读顺序

1. [ArkTS_Generic_Declaration_Examples.md](C:/Users/Administrator/Desktop/arkts-spec/Generics/ArkTS_Generic_Declaration_Examples.md)
2. [ArkTS_Generic_Constraint_Default_Inference_Examples.md](C:/Users/Administrator/Desktop/arkts-spec/Generics/ArkTS_Generic_Constraint_Default_Inference_Examples.md)
3. [ArkTS_Generic_Variance_Subtyping_Examples.md](C:/Users/Administrator/Desktop/arkts-spec/Generics/ArkTS_Generic_Variance_Subtyping_Examples.md)
4. [ArkTS_Generic_Cross_Cutting_Examples.md](C:/Users/Administrator/Desktop/arkts-spec/Generics/ArkTS_Generic_Cross_Cutting_Examples.md)
5. [ArkTS_Generic_Experimental_Examples.md](C:/Users/Administrator/Desktop/arkts-spec/Generics/ArkTS_Generic_Experimental_Examples.md)

## 覆盖范围

- 泛型可声明在哪些实体上
- 泛型如何显式或隐式实例化
- 类型参数的约束、默认值、依赖关系
- 泛型类 / 接口的变型、子类型关系、通配语义
- 泛型与类继承、接口实现、模块导出、重写、重载、类型擦除之间的联动
- 规范中和泛型直接相关的实验性场景

## 规范来源

本目录内容基于以下规范章节整理：

- `spec/5_generics.rst`
- `spec/3_types.rst`
- `spec/4_names.rst`
- `spec/9_classes.rst`
- `spec/10_interfaces.rst`
- `spec/13_modules.rst`
- `spec/15_semantics.rst`
- `spec/17_experimental.rst`

其中：

- 主规范场景优先来自 `5_generics.rst`、`3_types.rst`、`15_semantics.rst`
- 类 / 接口 / 模块联动规则来自 `9_classes.rst`、`10_interfaces.rst`、`13_modules.rst`
- 实验性能力单独放入实验性文档，不和主规范能力混写

## 组织方式

- `Overview / ...Rules` 系列：负责讲清规则、边界、术语和使用场景
- `...Examples` 系列：负责把同一主题拆成“规范场景 + 最小正确示例 + 最小错误示例”
- `arkts-generics-test-mindmap.md`：保留为测试设计脑图，不替代规则文档与示例文档

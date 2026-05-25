# Lambda Subtyping Normalization Cases

本目录覆盖 ArkTS 静态规范中 lambda/function type 子类型关系、上下文类型推断，以及 union 中 function type 规范化边界。

当前用例覆盖：

- lambda 上下文参数类型推断。
- function type 变量赋值中的参数逆变、返回值协变。
- 嵌套 function type 返回值和 callback 参数。
- required / optional 参数数量约束。
- rest 参数存在性和 rest 元素类型边界。
- generic function type alias 实例化后的协变/逆变。
- union 中 function type 括号要求、直接调用限制、子类型关系不自动窄化为单一函数类型。

目录：

- `Lambda_Subtyping_Normalization_Test_Design.md`：中文测试设计。
- `compile-pass/`：符合规范的正向用例。
- `compile-fail/`：违反规范的负向用例。

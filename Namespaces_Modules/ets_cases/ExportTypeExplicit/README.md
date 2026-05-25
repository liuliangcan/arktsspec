# Export Type Explicit Constraint Cases

本目录覆盖 ArkTS 静态规范中导出实体类型显式约束。

核心规则：导出变量、常量、函数、导出类 public/protected 成员、默认接口方法、接口 getter/setter 等必须显式声明完整类型签名。

目录：

- `Export_Type_Explicit_Constraint_Test_Design.md`：中文测试设计。
- `compile-pass/`：符合显式类型约束的用例。
- `compile-fail/`：违反显式类型约束的用例。

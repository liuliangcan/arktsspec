# Export No Implicit Export Cases

本目录覆盖 ArkTS 静态规范中“禁止隐式导出”的模块、namespace、re-export、导出 API 类型泄漏等场景。

## 目录

- `Export_No_Implicit_Export_Test_Mindmap.md`：中文测试设计脑图。
- `compile-pass/`：符合规范的显式导出用例。
- `compile-fail/`：违反禁止隐式导出或导出 API 约束的负向用例。

## 覆盖重点

- 顶层声明默认不导出。
- selective export 重命名后原名不对外可见。
- namespace 成员不隐式导出。
- re-export 不会补充源模块未导出的声明。
- 导出变量、函数、getter 必须显式标注类型。
- 导出 API 的签名、继承链、泛型约束不能包含未导出类型。

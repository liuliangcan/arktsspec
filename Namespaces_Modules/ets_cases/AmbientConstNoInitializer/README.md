# Ambient Const No Initializer Cases

本目录覆盖 ArkTS 静态规范中声明文件、ambient const/let/class field 禁止 initializer 的场景，并补充 ambient function/class/interface/enum/namespace/callable/indexer、`.ets` 中 declare 使用和 ambient 上下文限制。

目录：

- `Ambient_Const_No_Initializer_Test_Design.md`：中文测试设计。
- `compile-pass/`：合法 ambient 声明。
- `compile-fail/`：非法 initializer 负向用例。

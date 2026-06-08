# ObjectLiteralThisLambda

本目录覆盖 ArkTS 静态规范中 object literal、lambda、`this` 语义的交叉场景，重点看护“lambda 体内 object literal method 使用 `this`”的历史修复问题。

- `Object_Literal_This_Lambda_Test_Design.md`：测试设计。
- `compile-pass/`：应编译运行通过的用例。
- `compile-fail/`：应编译失败的负向用例。


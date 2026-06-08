# ArkTS 静态不支持类型因子

本文档记录不应放入正向“类型全集”的类型声明写法。以下结论已在 WSL 环境通过 `es2panda --extension=ets --opt-level=2` 实测确认。

## 交叉类型 `T & U`

结论：不支持，应使用接口继承或显式接口声明替代。

负向用例：[TYPE_FACTOR_FAIL_001_intersection_type_not_supported.ets](./compile-fail/TYPE_FACTOR_FAIL_001_intersection_type_not_supported.ets)

实际报错：

```text
Syntax error ESY145527: Intersection types are not supported, use inheritance instead!
```

## 内联对象类型 `{ field: T }`

结论：不支持使用对象字面量原地声明类型，应使用 `interface` 或 `class`。

负向用例：[TYPE_FACTOR_FAIL_002_inline_object_type_not_supported.ets](./compile-fail/TYPE_FACTOR_FAIL_002_inline_object_type_not_supported.ets)

实际报错：

```text
Syntax error ESY177354: Using object literals to declare types in place is not supported. Please declare types and interfaces explicitly!
```

## 与 TypeScript 的区别

`any` 和 `unknown` 是 TypeScript 类型，不应作为 ArkTS 静态正向类型因子。ArkTS 规范中的预定义顶层类型是大写 `Any`，且 `Any` 没有字段和方法，不能按 TypeScript `any` 使用。

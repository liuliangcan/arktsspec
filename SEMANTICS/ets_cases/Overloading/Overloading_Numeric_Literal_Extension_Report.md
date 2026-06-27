# ArkTS overload 数值字面量扩展验证报告

## 问题背景

测试发现如下场景中，当前实现会在 `float` overload 位于 `double` overload 之前时，把无后缀浮点字面量 `1.0` 解析到 `float` 分支：

```ts
class A {
  static foo(x: float): string {
    return 'float'
  }

  static foo(x: double): string {
    return 'double'
  }
}

A.foo(1.0) // 当前实际返回 float
```

但根据规范，无后缀 floating-point literal 的类型为 `double`，且 `let f: float = 1.0` 是编译期错误。因此 overload 调用上下文中 `1.0` 不应被当作可赋值给 `float` 的实参。

## 扩展验证结论

验证目录：`/home/xhl/arkcompiler/test/overloading_numeric_literal_cases`。

- `OVERLOAD_PASS_028_float_double_literal_known_issue.ets`：编译成功，运行失败，实际值 `'float'`，预期值 `'double'`。
- `OVERLOAD_PASS_031_explicit_float_double_order_known_issue.ets`：编译成功，运行失败，实际值 `'float'`，预期值 `'double'`。
- `OVERLOAD_PASS_032_instance_float_double_literal_known_issue.ets`：编译成功，运行失败，实际值 `'float'`，预期值 `'double'`。
- `OVERLOAD_PASS_033_float_number_literal_known_issue.ets`：编译成功，运行失败，实际值 `'float'`，预期值 `'number'`。
- 静态方法 `float/double`，`float` 在前时，`1.0` 当前实际选择 `float`，与规范一致性预期不符，标记为 `KNOWN_ISSUE`。
- 显式 overload list `float` 在前时，`1.0` 当前实际选择 `float`，与规范一致性预期不符，标记为 `KNOWN_ISSUE`。
- 实例方法 `float/double`，`float` 在前时，`1.0` 当前实际选择 `float`，问题不局限于静态方法。
- `float/number`，`float` 在前时，`1.0` 当前实际选择 `float`，说明 `number` 作为 `double` 别名时也受影响。
- `double` 在前、`double` 变量、`number` 变量、显式 `1.0f` 后缀场景表现符合预期。
- 整数字面量重载对照未发现异常，`byte/int` 和 `int/double` 均体现 first-match 与整数常量上下文推断规则。
- `let f: float = 1.0` 与 `let f: float = 1.11` 均用于负向对照，实际编译失败，报错为 `ESE0318: Type 'Double' cannot be assigned to type 'Float'`。

## 待反馈问题

当前实现疑似在 overload resolution 的 assignment-like context 中，对无后缀 floating-point literal 做了面向 `float` 目标类型的上下文适配，导致与普通赋值场景不一致。

建议反馈开发确认：调用上下文是否应允许 `double` 字面量 `1.0` 隐式匹配 `float` 参数。如果允许，则需要解释为何 `let f: float = 1.0` 被拒绝；如果不允许，则 overload resolution 当前 first-match 可行性判断存在缺陷。

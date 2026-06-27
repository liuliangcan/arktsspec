# ArkTS overload 数值字面量扩展测试脑图

```text
overload 数值字面量解析一致性
├─ 1. float / double 重载
│  ├─ 静态方法：float 在前，1.0 应按 double 字面量选择 double
│  ├─ 静态方法：double 在前，1.0 应选择 double
│  ├─ 实例方法：float 在前，1.0 应按 double 字面量选择 double
│  ├─ 显式 overload list：float 在前不应改变 1.0 的 double 类型事实
│  └─ 显式 float 后缀：1.0f 应选择 float
├─ 2. float / number 重载
│  ├─ number 是 double 的别名
│  ├─ float 在前，1.0 应选择 number
│  ├─ number 类型变量应选择 number
│  └─ 1.0f 应选择 float
├─ 3. 变量实参对照
│  ├─ float 变量选择 float
│  ├─ double 变量选择 double
│  └─ number 变量选择 double/number 对应分支
├─ 4. 整数字面量对照
│  ├─ byte 在前，1/127 可按上下文选择 byte
│  ├─ 128 超出 byte 范围，应选择 int
│  ├─ int 在前，1 选择 int
│  └─ double 在前，整数 1 可经 widening 选择 double
└─ 5. 赋值负向对照
   ├─ let f: float = 1.0 应编译失败
   └─ let f: float = 1.11 应编译失败
```

## 设计依据

- `spec/lexical.md`：无 `f` 后缀的 floating-point literal 类型为 `double`，`number` 是 `double` 的别名；有 `f` 后缀时类型为 `float`。
- `spec/semantics.md`：`let f: float = 3.14` 是编译期错误，`double` 不能赋值给 `float`。
- `spec/semantics.md`：overload resolution 按 overload set 顺序 first-match 选择可调用实体。
- `spec/conversions.md`：函数/方法调用属于 assignment-like context，应与赋值场景的可赋值性保持一致。

## 本轮新增用例

- `compile-pass/OVERLOAD_PASS_028_float_double_literal_known_issue.ets`
- `compile-pass/OVERLOAD_PASS_029_double_float_literal_order.ets`
- `compile-pass/OVERLOAD_PASS_030_integer_literal_narrowing_first_match.ets`
- `compile-pass/OVERLOAD_PASS_031_explicit_float_double_order_known_issue.ets`
- `compile-pass/OVERLOAD_PASS_032_instance_float_double_literal_known_issue.ets`
- `compile-pass/OVERLOAD_PASS_033_float_number_literal_known_issue.ets`
- `compile-pass/OVERLOAD_PASS_034_float_double_variable_arguments.ets`
- `compile-pass/OVERLOAD_PASS_035_integer_literal_numeric_widening_order.ets`
- `compile-fail/OVERLOAD_FAIL_028_float_declaration_rejects_unsuffixed_literal.ets`
- `compile-fail/OVERLOAD_FAIL_029_float_declaration_rejects_fraction_literal.ets`

# ArkTS lambda子类型规范化测试设计

## 规范依据

- `spec/expressions.md`：lambda expression 的类型是 function type，参数和返回类型组成 lambda 对应的函数类型；lambda 参数类型可在上下文中推断。
- `spec/types.md`：function type 用于表达函数签名，`Function` 是所有 function type 的直接超接口；union 中的 function type 必须用括号包围。
- `spec/semantics.md`：function type 子类型规则：
  - 子类型函数的参数个数 `m` 不多于目标函数参数个数 `n`。
  - 子类型函数的 required 参数个数不多于目标函数 required 参数个数。
  - 参数类型按逆变检查，即目标参数类型必须是源函数参数类型的子类型。
  - 返回类型按协变检查，即源函数返回类型必须是目标返回类型的子类型。
  - rest 参数存在性和元素类型按规范约束检查。
- `spec/types.md`：union normalization 会展开 type alias、消除重复类型；class 父子类型不会因子类型关系被折叠。规范未明确说明 function type 在 union normalization 中按子类型吸收，因此用例按“相同 function type 消除，不同 function type 保留”设计。

## 测试设计脑图

```text
Lambda子类型规范化
├─ 1. lambda上下文类型推断
│  ├─ PASS：目标类型为 (p: Object) => Object，lambda 写 e => e
│  ├─ PASS：目标类型为 (p: int) => int，lambda 写 p => p + 1
│  └─ FAIL：无上下文且 lambda 参数无类型，无法推断参数类型
├─ 2. 返回类型协变
│  ├─ PASS：(Base) => Derived 可赋值给 (Base) => Base
│  └─ FAIL：(Base) => Base 不可赋值给 (Base) => Derived
├─ 3. 参数类型逆变
│  ├─ PASS：(Base) => Base 可赋值给 (Derived) => Base
│  └─ FAIL：(Derived) => Base 不可赋值给 (Base) => Base
├─ 4. 参数个数规范化
│  ├─ PASS：源 lambda 参数个数少于目标 function type
│  └─ FAIL：源 lambda 参数个数多于目标 function type
├─ 5. optional参数
│  ├─ PASS：目标 optional 参数，源 lambda 使用 optional 参数
│  ├─ PASS：目标 optional 参数，源 lambda 参数更少
│  └─ FAIL：目标 optional 参数，源 lambda 将第一个参数声明为 mandatory
├─ 6. Function超接口
│  ├─ PASS：lambda 可赋值给 Function
│  └─ FAIL：Function 类型变量不能直接调用
├─ 7. union中function type规范化
│  ├─ PASS：相同 function type 通过 alias 进入 union 后应等价于单一函数类型
│  ├─ PASS：不同 function type 在 union 中必须用括号包围
│  ├─ FAIL：union 中未加括号的 function type
│  └─ FAIL：不同 function type union 变量不能直接调用
└─ 8. rest参数
   ├─ PASS：源和目标均为 rest 参数函数类型
   └─ FAIL：源函数类型带 rest 参数但目标函数类型无 rest 参数
```

## 验证策略

- `compile-pass`：编译通过，包含必要运行断言。
- `compile-fail`：编译失败，`@expect-error` 后续按 WSL 实际日志回填。
- 如果编译器行为与规范不一致，标记 `KNOWN_ISSUE` 并写入运行报告。

## 补充覆盖点

本次针对 lambda/function type 子类型规范化继续补充以下 5 类场景：

1. 函数类型变量赋值
   - `LAMBDA_SUBTYPE_PASS_010_function_type_variable_assignment.ets`
   - `LAMBDA_SUBTYPE_FAIL_010_function_type_variable_assignment_reverse.ets`
   - 覆盖变量到变量赋值时的参数逆变、返回值协变，而不是只覆盖 lambda 字面量赋值。

2. 嵌套函数类型返回值
   - `LAMBDA_SUBTYPE_PASS_011_nested_function_return_type.ets`
   - `LAMBDA_SUBTYPE_FAIL_011_nested_function_return_type_reverse.ets`
   - 覆盖外层函数返回值协变时，返回类型本身仍需按 function type 子类型规则递归检查。

3. 嵌套 callback 参数
   - `LAMBDA_SUBTYPE_PASS_012_nested_callback_parameter_type.ets`
   - `LAMBDA_SUBTYPE_FAIL_012_nested_callback_parameter_type_reverse.ets`
   - 覆盖外层参数逆变叠加内层 callback 参数逆变/返回协变的组合场景。

4. rest 元素类型边界
   - `LAMBDA_SUBTYPE_PASS_013_rest_element_type_contravariant.ets`
   - `LAMBDA_SUBTYPE_FAIL_013_rest_element_type_not_contravariant.ets`
   - 覆盖 rest 参数共同出现时的兼容性，以及 rest 元素类型不兼容时的失败行为。

5. generic function type 与 union function subtype 归一化边界
   - `LAMBDA_SUBTYPE_PASS_014_generic_function_type_alias_variance.ets`
   - `LAMBDA_SUBTYPE_FAIL_014_union_function_subtype_not_narrowed.ets`
   - 覆盖泛型 function type alias 实例化后的协变/逆变，以及 union 中存在 function subtype 关系时不应直接窄化为更具体函数类型。

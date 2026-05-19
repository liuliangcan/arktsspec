# Callable Types with `$_instantiate` 测试设计

## 规范依据

ArkTS 静态语言规范 `spec/experimental.md` 中 `Callable Types` 与
`Callable Types with $_instantiate Method` 规定：

- 只有 class type 可以 callable。
- class 若定义 static `$_invoke` 或 static `$_instantiate`，类名可用于 type call expression。
- class 不能同时定义 static `$_invoke` 和 static `$_instantiate`。
- `$_instantiate` 用于 type call expression 时，第一个参数必须是 factory。
- factory 类型必须是无参函数，并返回声明 `$_instantiate` 的当前 class 类型。
- type call expression 会隐式传入 factory 参数。
- 若 factory 非 optional，则编译器自动生成 factory。
- 若 factory 是 optional，则使用用户提供的默认 factory。
- 若使用自动生成 factory，则 class 必须有无参构造器。
- instance `$_instantiate` 不会让 class callable。
- generic class 不能声明 `$_instantiate`。

## 测试目标

验证 callable class type 的 `$_instantiate` 语义，以及它和 static 成员继承链截断的交叉行为。

## 用例清单

### compile-pass

```text
CALLABLE_PASS_001_instantiate_no_args.ets
CALLABLE_PASS_002_explicit_instantiate_call.ets
CALLABLE_PASS_003_instantiate_with_extra_arg.ets
CALLABLE_PASS_004_instantiate_returns_string.ets
CALLABLE_PASS_005_overloaded_instantiate.ets
CALLABLE_PASS_006_optional_factory_default.ets
CALLABLE_PASS_007_no_default_ctor_optional_factory.ets
CALLABLE_PASS_008_explicit_factory_for_no_default_ctor.ets
CALLABLE_PASS_009_instance_instantiate_method_regular_call.ets
CALLABLE_PASS_010_new_expression_uses_constructor.ets
CALLABLE_PASS_011_child_declares_own_instantiate.ets
```

### compile-fail

```text
CALLABLE_FAIL_001_non_callable_class_type_call.ets
CALLABLE_FAIL_002_invoke_and_instantiate_both_defined.ets
CALLABLE_FAIL_003_wrong_factory_first_parameter.ets
CALLABLE_FAIL_004_factory_returns_other_type.ets
CALLABLE_FAIL_005_no_default_constructor_auto_factory.ets
CALLABLE_FAIL_006_same_params_different_return.ets
CALLABLE_FAIL_007_instance_instantiate_not_callable.ets
CALLABLE_FAIL_008_generic_class_instantiate_forbidden.ets
CALLABLE_FAIL_009_missing_extra_argument.ets
CALLABLE_FAIL_010_extra_argument_type_mismatch.ets
CALLABLE_FAIL_011_explicit_call_missing_factory.ets
CALLABLE_FAIL_012_factory_with_parameter.ets
CALLABLE_FAIL_013_child_does_not_inherit_base_instantiate.ets
```

### runtime

```text
CALLABLE_RT_001_auto_factory_creates_instance.ets
CALLABLE_RT_002_optional_factory_default_used.ets
CALLABLE_RT_003_extra_argument_sets_field.ets
CALLABLE_RT_004_explicit_instantiate_call.ets
CALLABLE_RT_005_new_uses_constructor_not_instantiate.ets
CALLABLE_RT_006_overloaded_instantiate.ets
CALLABLE_RT_007_instantiate_returns_string.ets
CALLABLE_RT_008_base_and_child_own_instantiate.ets
```

## 交叉验证点

父类 static `$_instantiate` 不应被子类继承：

```ts
class Base {
  static $_instantiate(factory: () => Base): Base {
    return factory()
  }
}

class Child extends Base {}

Child() // 应编译失败
```

如果该代码编译通过，说明 callable 判断错误沿用了父类 static `$_instantiate`，
违反 static members are not inherited。

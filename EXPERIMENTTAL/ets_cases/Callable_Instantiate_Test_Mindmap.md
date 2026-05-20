# ArkTS Callable Types with `$_instantiate` 测试设计脑图

> 覆盖规范：`spec/experimental.md` / `17_experimental.rst` 中 `Callable Types with $_instantiate Method`。

---

## 1. 规范核心

### 1.1 callable class type
- class 如果声明 static `$_invoke` 或 static `$_instantiate`，类名可用于 type call expression。
- class 不能同时声明 static `$_invoke` 和 static `$_instantiate`。
- instance `$_instantiate` 不会使 class callable。

### 1.2 `$_instantiate` factory 参数
- 用于 type call expression 时，`$_instantiate` 第一参数必须是 factory。
- factory 必须是无参函数类型。
- factory 返回类型必须是声明 `$_instantiate` 的当前 class type。
- type call expression 隐式传入 factory 参数。
- 显式调用 `C.$_instantiate(...)` 时必须显式传入 factory。

### 1.3 factory 生成规则
- 如果 factory 参数不是 optional，编译器自动生成 factory。
- 自动生成 factory 要求 class 有无参构造器。
- 如果 factory 参数是 optional，则使用用户提供的默认 factory。
- optional factory 默认实现可显式调用带参构造器。

### 1.4 overload 与返回类型
- `$_instantiate` 可有额外参数。
- 额外参数必须由 type call expression 显式提供。
- 可存在多个参数集不同的 static `$_instantiate`。
- 相同参数集但不同返回类型应编译失败。
- `$_instantiate` 返回类型可与 class type 不同。

### 1.5 泛型限制与继承边界
- generic class 不能声明引用 class type parameter 的 static `$_instantiate`。
- 父类 static `$_instantiate` 不应被子类继承。

---

## 2. 正向用例设计

### 2.1 自动 factory
- `CALLABLE_PASS_001_instantiate_no_args.ets`
- 预期：类有无参构造器时，`C()` 隐式生成 factory 并返回实例。

### 2.2 显式 `$_instantiate` 调用
- `CALLABLE_PASS_002_explicit_instantiate_call.ets`
- `CALLABLE_PASS_008_explicit_factory_for_no_default_ctor.ets`
- 预期：显式调用时手动传入 factory，可支持无默认构造器类。

### 2.3 额外参数
- `CALLABLE_PASS_003_instantiate_with_extra_arg.ets`
- 预期：`C(arg)` 隐式传入 factory，同时把用户参数传给额外参数。

### 2.4 任意返回类型
- `CALLABLE_PASS_004_instantiate_returns_string.ets`
- 预期：`$_instantiate` 返回类型可不是当前 class type。

### 2.5 overload
- `CALLABLE_PASS_005_overloaded_instantiate.ets`
- 预期：不同参数集的 `$_instantiate` 可按调用参数选择。

### 2.6 optional factory 默认实现
- `CALLABLE_PASS_006_optional_factory_default.ets`
- `CALLABLE_PASS_007_no_default_ctor_optional_factory.ets`
- 预期：factory 可选且有默认实现时，type call 使用默认 factory。
- 当前实现差异：`CALLABLE_PASS_007` 实际编译失败，待反馈开发。

### 2.7 instance 方法不影响普通调用
- `CALLABLE_PASS_009_instance_instantiate_method_regular_call.ets`
- 预期：instance `$_instantiate` 可作为普通实例方法调用。

### 2.8 new 表达式不调用 `$_instantiate`
- `CALLABLE_PASS_010_new_expression_uses_constructor.ets`
- 预期：`new C()` 调用构造器，不调用 `$_instantiate`。

### 2.9 子类声明自己的 `$_instantiate`
- `CALLABLE_PASS_011_child_declares_own_instantiate.ets`
- 预期：子类自己声明 static `$_instantiate` 后可 callable。

---

## 3. 负向用例设计

### 3.1 非 callable class
- `CALLABLE_FAIL_001_non_callable_class_type_call.ets`
- 预期：既无 static `$_invoke` 也无 static `$_instantiate` 时，`C()` 编译失败。

### 3.2 `$_invoke` 与 `$_instantiate` 互斥
- `CALLABLE_FAIL_002_invoke_and_instantiate_both_defined.ets`
- 预期：同一 class 同时声明两者编译失败。

### 3.3 factory 第一参数错误
- `CALLABLE_FAIL_003_wrong_factory_first_parameter.ets`
- `CALLABLE_FAIL_004_factory_returns_other_type.ets`
- `CALLABLE_FAIL_012_factory_with_parameter.ets`
- 预期：第一参数不是无参 factory，或返回类型不是当前 class type，均编译失败。
- 当前实现差异：`CALLABLE_FAIL_012` 实际编译成功，已标记 `@expect-error`，待反馈开发。

### 3.4 自动 factory 无法构造
- `CALLABLE_FAIL_005_no_default_constructor_auto_factory.ets`
- 预期：非 optional factory 需要自动生成 factory，类无无参构造器时编译失败。

### 3.5 相同参数集不同返回类型
- `CALLABLE_FAIL_006_same_params_different_return.ets`
- 预期：参数集相同但返回类型不同的 `$_instantiate` 编译失败。

### 3.6 instance `$_instantiate` 不使类 callable
- `CALLABLE_FAIL_007_instance_instantiate_not_callable.ets`
- 预期：只有 instance `$_instantiate` 时 `C()` 编译失败。

### 3.7 泛型 class 限制
- `CALLABLE_FAIL_008_generic_class_instantiate_forbidden.ets`
- 预期：static `$_instantiate` 不能引用 class type parameter。

### 3.8 额外参数缺失或类型不匹配
- `CALLABLE_FAIL_009_missing_extra_argument.ets`
- `CALLABLE_FAIL_010_extra_argument_type_mismatch.ets`
- 预期：缺少 required extra argument 或类型不兼容时编译失败。

### 3.9 显式调用缺少 factory
- `CALLABLE_FAIL_011_explicit_call_missing_factory.ets`
- 预期：`C.$_instantiate()` 显式调用必须传入 factory。

### 3.10 子类不继承父类 static `$_instantiate`
- `CALLABLE_FAIL_013_child_does_not_inherit_base_instantiate.ets`
- 预期：子类未声明自己的 static `$_instantiate` 时不可 callable。
- 当前实现差异：实际编译成功，已标记 `@expect-error`，待反馈开发。

---

## 4. 运行时用例设计

### 4.1 自动 factory 创建实例
- `CALLABLE_RT_001_auto_factory_creates_instance.ets`
- 断言 `C()` 返回实例字段符合预期。

### 4.2 optional factory 默认实现
- `CALLABLE_RT_002_optional_factory_default_used.ets`
- 断言默认 factory 被使用。

### 4.3 额外参数写入实例字段
- `CALLABLE_RT_003_extra_argument_sets_field.ets`
- 断言 `C(value)` 将参数正确传入 `$_instantiate`。

### 4.4 显式 `$_instantiate` 调用
- `CALLABLE_RT_004_explicit_instantiate_call.ets`
- 断言显式 factory 生效。

### 4.5 `new` 与 type call 分离
- `CALLABLE_RT_005_new_uses_constructor_not_instantiate.ets`
- 断言 `new C()` 不走 `$_instantiate`。

### 4.6 overload 选择
- `CALLABLE_RT_006_overloaded_instantiate.ets`
- 断言不同参数调用选择不同 overload。

### 4.7 任意返回类型
- `CALLABLE_RT_007_instantiate_returns_string.ets`
- 断言 type call 返回 string。

### 4.8 父类和子类各自 `$_instantiate`
- `CALLABLE_RT_008_base_and_child_own_instantiate.ets`
- 断言父类、子类各自使用自己声明的 static `$_instantiate`。

---

## 5. 验证结果

### 5.1 WSL 验证脚本
- 脚本：`EXPERIMENTTAL/run_callable_cases_wsl.sh`
- 拷贝目录：`/home/xhl/arkcompiler/test/callable_ets_cases`
- 汇总文件：`/home/xhl/arkcompiler/test/callable_ets_cases/callable_run_summary.tsv`

### 5.2 当前验证汇总
- 总用例：32
- 符合预期：29
- 不符合预期：3
- 不一致用例：
  - `CALLABLE_FAIL_012_factory_with_parameter.ets`
  - `CALLABLE_FAIL_013_child_does_not_inherit_base_instantiate.ets`
  - `CALLABLE_PASS_007_no_default_ctor_optional_factory.ets`

---

## 6. 覆盖矩阵

| 覆盖点 | 正向 | 负向 | 运行时 |
| --- | ---: | ---: | ---: |
| 非 callable class 检查 | 0 | 1 | 0 |
| `$_invoke` / `$_instantiate` 互斥 | 0 | 1 | 0 |
| factory 参数合法性 | 2 | 3 | 2 |
| 自动 factory 与无参构造器 | 1 | 1 | 1 |
| optional factory 默认实现 | 2 | 0 | 1 |
| 额外参数 | 1 | 2 | 1 |
| overload | 1 | 1 | 1 |
| 任意返回类型 | 1 | 0 | 1 |
| instance `$_instantiate` | 1 | 1 | 0 |
| 泛型限制 | 0 | 1 | 0 |
| 显式调用 | 2 | 1 | 1 |
| static 成员继承链截断 | 1 | 1 | 1 |

---

## 7. 反馈开发重点

### 7.1 factory 带参数未被拒绝
- 现象：`(value: int) => C` 被当作合法 factory。
- 规范预期：factory 必须是 `() => C`。
- 对应用例：`CALLABLE_FAIL_012_factory_with_parameter.ets`。

### 7.2 子类错误继承父类 static `$_instantiate`
- 现象：子类未声明 `$_instantiate`，但 `Child()` 编译运行成功。
- 规范预期：static members are not inherited。
- 对应用例：`CALLABLE_FAIL_013_child_does_not_inherit_base_instantiate.ets`。

### 7.3 optional factory 默认实现被错误拒绝
- 现象：factory 参数 optional 且提供默认实现，但类无无参构造器时编译失败。
- 规范预期：使用默认 factory，不应要求无参构造器。
- 对应用例：`CALLABLE_PASS_007_no_default_ctor_optional_factory.ets`。


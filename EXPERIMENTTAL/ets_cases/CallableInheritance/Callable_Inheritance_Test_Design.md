# Callable 特殊静态方法继承测试设计

## 1. 规范依据

- callable class 必须直接定义 static `$_invoke` 或 static `$_instantiate`。
- superclass static members 不被 subclass 继承。
- class static methods 不实现、也不 override 父类或父接口方法。
- 子类同名 static 方法是独立声明，其候选签名不得回退到父类。
- 同一个 class 不能同时定义 static `$_invoke` 和 static `$_instantiate`。
  由于父类 static 方法不继承，父子类分别选择不同 callable 机制不构成冲突。

## 2. 测试因子

| 维度 | 测试点 |
|---|---|
| 方法种类 | `$_invoke`、`$_instantiate` |
| 继承层级 | 父子两级、Root-Middle-Leaf 三级 |
| 子类行为 | 不声明、同名同签名、同名不同签名、声明另一种 callable 方法 |
| 调用方式 | type call、显式特殊方法调用 |
| override | `static override $_invoke`、`static override $_instantiate` |
| 解析边界 | 子类候选集不得回退父类签名 |
| 运行时 | 父类和子类分别命中自己直接声明的方法 |

## 3. 用例矩阵

### 3.1 编译通过

- `CALLABLE_INHERIT_PASS_001_child_own_invoke_same_signature.ets`：父子同签名，各自直接声明。
- `CALLABLE_INHERIT_PASS_002_child_own_invoke_different_signature.ets`：子类不同签名，不产生 override。
- `CALLABLE_INHERIT_PASS_003_base_invoke_child_instantiate.ets`：父类 invoke，子类 instantiate。
- `CALLABLE_INHERIT_PASS_004_base_instantiate_child_invoke.ets`：父类 instantiate，子类 invoke。
- `CALLABLE_INHERIT_PASS_005_leaf_declares_own_invoke.ets`：三级继承中 Leaf 直接声明后 callable。

### 3.2 编译失败

- `CALLABLE_INHERIT_FAIL_001_child_does_not_inherit_invoke_type_call.ets`：`Child()` 不继承父类 invoke。
- `CALLABLE_INHERIT_FAIL_002_child_does_not_inherit_invoke_explicit_call.ets`：`Child.$_invoke()` 不可用。
- `CALLABLE_INHERIT_FAIL_003_child_invoke_no_base_signature_fallback.ets`：子类调用不回退父类签名。
- `CALLABLE_INHERIT_FAIL_004_static_override_invoke_forbidden.ets`：static invoke 禁止 override。
- `CALLABLE_INHERIT_FAIL_005_static_override_instantiate_forbidden.ets`：static instantiate 禁止 override。
- `CALLABLE_INHERIT_FAIL_006_leaf_does_not_inherit_root_invoke.ets`：多级继承也不传播 static invoke。
- `CALLABLE_INHERIT_FAIL_007_child_does_not_inherit_instantiate_explicit_call.ets`：显式 instantiate 不继承。
- `CALLABLE_INHERIT_FAIL_008_child_instantiate_no_base_signature_fallback.ets`：子类 instantiate 不回退父类签名。

### 3.3 运行时

- `CALLABLE_INHERIT_RT_001_base_child_own_invoke.ets`：输出 `base-invoke`、`child-invoke`。
- `CALLABLE_INHERIT_RT_002_base_invoke_child_instantiate.ets`：父子采用不同 callable 机制。
- `CALLABLE_INHERIT_RT_003_base_instantiate_child_invoke.ets`：反向组合。
- `CALLABLE_INHERIT_RT_004_base_child_own_instantiate.ets`：父子 factory 分别创建正确类型。

## 4. 判定原则

1. 子类没有直接声明 callable 特殊静态方法时，子类 type call 和通过子类名的显式调用均失败。
2. 子类直接声明后，只使用子类当前作用域中的签名，不向父类回退。
3. `override` 用于这两个 static 方法必须报错。
4. 父子各自声明时，调用结果由类名及该类直接声明的方法确定，不发生动态分派。

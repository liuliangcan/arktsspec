# 静态成员继承链截断测试设计

## 规范依据

ArkTS 静态语言规范 `spec/classes.md` 明确规定：

- 父类的 static members 不会被子类继承。
- 该规则适用于 static fields、static methods、static accessors。
- 子类如果要使用父类静态成员，必须显式使用父类类名限定访问。
- static methods 不会参与 override。

`spec/semantics.md` 对 static method overload set 也有对应规则：

- class static method overload set 只包含当前 class scope 中直接声明的 static methods。
- static methods are not inherited。

## 测试目标

验证 ArkTS 编译器不会沿继承链查找父类 static 成员。

同时验证：

- 父类类名显式访问 static 成员合法。
- 子类可以声明自己的同名 static 成员，但这不是 override。
- 子类同名 static method 不会和父类 static method 组成 overload set。
- 多级继承中也不会继承祖先类 static 成员。

## 用例清单

### compile-pass

```text
STATIC_PASS_001_base_static_method_access.ets
STATIC_PASS_002_base_static_field_access.ets
STATIC_PASS_003_base_static_accessor_access.ets
STATIC_PASS_004_child_declares_own_static_method.ets
STATIC_PASS_005_child_static_method_no_base_overload.ets
STATIC_PASS_006_leaf_explicit_root_static_access.ets
STATIC_PASS_007_child_instance_method_explicit_base_static_access.ets
STATIC_PASS_008_child_static_method_explicit_base_static_access.ets
```

### compile-fail

```text
STATIC_FAIL_001_child_cannot_call_base_static_method.ets
STATIC_FAIL_002_child_cannot_access_base_static_field.ets
STATIC_FAIL_003_child_cannot_access_base_static_accessor.ets
STATIC_FAIL_004_leaf_cannot_call_root_static_method.ets
STATIC_FAIL_005_child_static_no_fallback_to_base_signature.ets
STATIC_FAIL_006_static_overload_set_excludes_base.ets
STATIC_FAIL_007_static_override_modifier_forbidden.ets
STATIC_FAIL_008_static_method_cannot_use_this.ets
STATIC_FAIL_009_static_method_cannot_use_super.ets
```

### runtime

```text
STATIC_RT_001_base_static_method_access.ets
STATIC_RT_002_child_own_static_method_access.ets
STATIC_RT_003_child_explicit_base_static_access.ets
STATIC_RT_004_leaf_explicit_root_static_access.ets
```

## 预期风险点

如果以下用例编译通过，说明实现错误地沿继承链查找 static 成员：

```ts
class Base {
  static foo(): int { return 1 }
}

class Child extends Base {}

Child.foo() // 应编译失败
```

## 已知失败用例

```text
STATIC_FAIL_005_child_static_no_fallback_to_base_signature.ets
```

当前验证结果：预期编译失败，实际编译成功。

结论：该用例标记为当前失败，待反馈开发人员。该用例继续保留在 `compile-fail` 目录下，用于持续验证编译器是否修复子类 static 方法解析错误回退到父类 static 方法的问题。

如果以下用例编译通过，说明 static method overload set 错误包含父类方法：

```ts
class Base {
  static foo(): int { return 1 }
}

class Child extends Base {
  static foo(p: string): int { return 2 }
}

Child.foo() // 应编译失败
```

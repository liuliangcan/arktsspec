# ArkTS 静态成员继承链截断测试设计脑图

> 覆盖规范：`spec/classes.md` 中 static members are not inherited，以及 `spec/semantics.md` 中 class static method overload set 只包含当前 class scope 直接声明的 static methods。

---

## 1. 规范核心

### 1.1 static 成员不继承
- 父类 static field 不被子类继承。
- 父类 static method 不被子类继承。
- 父类 static accessor 不被子类继承。
- 子类使用父类 static 成员时，必须显式使用父类名限定访问。

### 1.2 static method 不参与 override
- class static methods never implement or override superclass or superinterface methods。
- `static override` 组合应编译失败。
- 子类同名 static method 是新的静态方法声明，不是 override。

### 1.3 static method overload set 截断
- 子类 static overload set 只包含子类 class scope 中直接声明的同名 static methods。
- 子类同名 static method 匹配失败后，不应回退查找父类同名 static method。
- 多级继承链中也不应查找祖先类 static methods。

---

## 2. 正向用例设计

### 2.1 父类名显式访问
- `STATIC_PASS_001_base_static_method_access.ets`
- `STATIC_PASS_002_base_static_field_access.ets`
- `STATIC_PASS_003_base_static_accessor_access.ets`
- 预期：通过父类名访问父类 static 成员，编译成功。

### 2.2 子类声明自己的 static 成员
- `STATIC_PASS_004_child_declares_own_static_method.ets`
- 预期：子类可声明与父类同名或不同名 static method，但它不是 override。

### 2.3 子类 static 方法只使用本类签名
- `STATIC_PASS_005_child_static_method_no_base_overload.ets`
- 预期：调用子类自己声明的签名时编译成功。

### 2.4 多级继承显式访问祖先类 static
- `STATIC_PASS_006_leaf_explicit_root_static_access.ets`
- 预期：叶子类不能继承祖先 static 成员，但可通过祖先类名显式访问。

### 2.5 类内部显式访问父类 static
- `STATIC_PASS_007_child_instance_method_explicit_base_static_access.ets`
- `STATIC_PASS_008_child_static_method_explicit_base_static_access.ets`
- 预期：实例方法和 static 方法内部均可用父类名显式访问父类 static 成员。

---

## 3. 负向用例设计

### 3.1 子类不能直接访问父类 static 成员
- `STATIC_FAIL_001_child_cannot_call_base_static_method.ets`
- `STATIC_FAIL_002_child_cannot_access_base_static_field.ets`
- `STATIC_FAIL_003_child_cannot_access_base_static_accessor.ets`
- 预期：编译失败，子类名不能解析父类 static method、field、accessor。

### 3.2 多级继承链不能透传 static 成员
- `STATIC_FAIL_004_leaf_cannot_call_root_static_method.ets`
- 预期：叶子类不能直接调用祖先类 static method。

### 3.3 子类同名 static 方法不回退父类签名
- `STATIC_FAIL_005_child_static_no_fallback_to_base_signature.ets`
- 预期：子类只声明 `foo(string)`，调用 `Child.foo()` 应编译失败。
- 当前实现差异：实际编译成功，已标记 `@expect-error`，待反馈开发。

### 3.4 static overload set 不包含父类 static method
- `STATIC_FAIL_006_static_overload_set_excludes_base.ets`
- 预期：子类只声明 `foo(string)`，调用 `Child.foo(1)` 不应匹配父类 `foo(int)`。
- 当前实现差异：实际编译成功，已标记 `@expect-error`，待反馈开发。

### 3.5 static method 约束
- `STATIC_FAIL_007_static_override_modifier_forbidden.ets`
- `STATIC_FAIL_008_static_method_cannot_use_this.ets`
- `STATIC_FAIL_009_static_method_cannot_use_super.ets`
- 预期：`static override`、static 方法中使用 `this`、static 方法中使用 `super` 均编译失败。

---

## 4. 运行时用例设计

### 4.1 父类 static 正常访问
- `STATIC_RT_001_base_static_method_access.ets`
- 断言父类名显式调用结果正确。

### 4.2 子类自己的 static method
- `STATIC_RT_002_child_own_static_method_access.ets`
- 断言子类调用的是子类自己声明的 static method。

### 4.3 子类中显式访问父类 static
- `STATIC_RT_003_child_explicit_base_static_access.ets`
- 断言子类方法内部显式使用父类名时行为正确。

### 4.4 多级继承显式访问祖先 static
- `STATIC_RT_004_leaf_explicit_root_static_access.ets`
- 断言通过祖先类名访问成功，不依赖继承链透传。

---

## 5. 验证结果

### 5.1 WSL 验证脚本
- 脚本：`Classes/run_static_member_cases_wsl.sh`
- 拷贝目录：`/home/xhl/arkcompiler/test/static_member_ets_cases`
- 汇总文件：`/home/xhl/arkcompiler/test/static_member_ets_cases/static_member_run_summary.tsv`

### 5.2 当前验证汇总
- 总用例：21
- 符合预期：19
- 不符合预期：2
- 不一致用例：
  - `STATIC_FAIL_005_child_static_no_fallback_to_base_signature.ets`
  - `STATIC_FAIL_006_static_overload_set_excludes_base.ets`

---

## 6. 覆盖矩阵

| 覆盖点 | 正向 | 负向 | 运行时 |
| --- | ---: | ---: | ---: |
| static method 不继承 | 2 | 4 | 2 |
| static field 不继承 | 1 | 1 | 0 |
| static accessor 不继承 | 1 | 1 | 0 |
| 多级继承链截断 | 1 | 1 | 1 |
| 父类名显式访问 | 4 | 0 | 3 |
| static override 禁止 | 0 | 1 | 0 |
| static 方法中 this/super 禁止 | 0 | 2 | 0 |
| static overload set 截断 | 1 | 2 | 1 |

---

## 7. 反馈开发重点

### 7.1 子类 static 调用错误回退父类
- 现象：子类同名 static method 不匹配时，当前实现可能继续查找父类 static method。
- 风险：破坏 static members are not inherited。

### 7.2 子类 static overload set 错误包含父类 method
- 现象：`Child.foo(1)` 匹配了 `Base.foo(int)`。
- 风险：破坏 static method overload set 的 class scope 边界。


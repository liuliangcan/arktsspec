# AI 辅助 ArkTS 静态规范测试发现问题汇总表

## 维护说明

本表用于记录在 ArkTS 静态语言规范测试过程中，借助 AI 辅助阅读 spec、设计测试点、生成/补充用例、执行验证后发现并确认的问题。

后续新增问题时，按以下原则同步更新：

- 只有经过用例验证且确认与预期不一致的问题才登记。
- 如果多个用例暴露同一根因，在“关联用例”中合并记录，避免重复统计为多个独立问题。
- “问题类型数”按独立根因统计，“用例暴露数”按不符合预期的用例数量统计。
- 对暂未确认的问题，状态标记为“待确认”；确认后改为“待反馈开发”或“已反馈”。

当前统计：

```text
不符合预期用例数：21
独立问题类型数：19
```

## 问题汇总表

| ID | 模块 | 关联用例/报告 | 问题现象 | 预期 | 实际 | 问题性质 | 状态 |
|---|---|---|---|---|---|---|---|
| AI-ARKTS-001 | Semantics / Overload | `SEMANTICS/nullish_overload_resolution_issue_report.md`；`SEM_PASS_005_parent_static_type_keeps_parent_generic.ets` | 父类静态类型调用父类泛型方法时，运行期错误分派到子类 `Object` 方法 | 应执行父类泛型方法，`c.res == 1` | 实际执行子类方法，`c.res == 2` | overload / override 分派错误 | 待反馈开发 |
| AI-ARKTS-002 | Classes / Field Override | `Classes/ets_cases/Field_Override_Interface_Property_Issue_Report.md` | 子类同名同类型 field 覆盖父类 field 后，通过父类类型访问仍返回父类初始化值 | `get_field(a)` 应返回子类覆盖后的 `"abc"` | 实际返回父类字段初始值 `5` | field override 存储/访问路径错误 | 待反馈开发 |
| AI-ARKTS-003 | Classes / Static Member | `STATIC_FAIL_005_child_static_no_fallback_to_base_signature.ets` | 子类 static 方法签名不匹配时，调用错误回退到父类 static 方法 | 应编译失败 | 实际编译运行成功 | static 成员继承链截断未生效 | 待反馈开发 |
| AI-ARKTS-004 | Classes / Static Member / Overload | `STATIC_FAIL_006_static_overload_set_excludes_base.ets`；`OVERLOAD_FAIL_026_static_method_not_inherited_for_overload.ets` | 子类 static overload set 错误包含父类 static 方法 | 应只看当前类 static 方法并编译失败 | 实际解析到父类 static 方法并编译通过 | static overload set 边界错误 | 待反馈开发 |
| AI-ARKTS-005 | Experimental / Callable `$_instantiate` | `CALLABLE_FAIL_012_factory_with_parameter.ets` | `$_instantiate` factory 第一参数不是无参函数时未拒绝 | 应编译失败 | 实际编译运行成功 | callable factory 参数形态检查不足 | 待反馈开发 |
| AI-ARKTS-006 | Experimental / Callable `$_instantiate` | `CALLABLE_FAIL_013_child_does_not_inherit_base_instantiate.ets` | 子类未声明 `$_instantiate` 时错误继承父类 static `$_instantiate` 并变为 callable | 应编译失败 | 实际编译运行成功 | static `$_instantiate` 继承链错误 | 待反馈开发 |
| AI-ARKTS-007 | Experimental / Callable `$_instantiate` | `CALLABLE_PASS_007_no_default_ctor_optional_factory.ets` | optional factory 有默认实现且类无无参构造器时被错误拒绝 | 应编译运行成功 | 实际编译失败 | callable optional factory 处理错误 | 待反馈开发 |
| AI-ARKTS-008 | Types / Any | `ANY_FAIL_039_nonnullable_reject_null.ets` | `NonNullable<Any>` 未拒绝 `null` | 应编译失败 | 实际编译运行成功 | `NonNullable<Any>` 语义疑点 | 待确认/待反馈 |
| AI-ARKTS-009 | Types / Any | `ANY_FAIL_040_nonnullable_reject_undefined.ets` | `NonNullable<Any>` 未拒绝 `undefined` | 应编译失败 | 实际编译运行成功 | `NonNullable<Any>` 语义疑点 | 待确认/待反馈 |
| AI-ARKTS-010 | Generics / 5.2.3 | `GC_PASS_009_method_default_fallback_under_constraint.ets` | 方法默认类型参数无推断源时回退到外层类型参数场景编译失败 | 应编译通过 | 实际编译失败，`Type 'T' cannot be assigned to type 'Derived'` | 泛型默认/约束推断不一致 | 待确认/待反馈 |
| AI-ARKTS-011 | Generics / 5.2.3 | `GC_PASS_018_generic_method_explicit_type_argument_satisfied.ets` | 显式方法类型实参满足方法级约束时编译失败 | 应编译通过 | 实际编译失败，提示类型实参不满足约束 | 泛型显式类型实参约束判断异常 | 待确认/待反馈 |
| AI-ARKTS-012 | Namespaces / Ambient | `AMBIENT_CONST_FAIL_009_mixed_ambient_and_non_ambient.ets` | 顶层 ambient declaration 与普通 declaration 混用未报错 | 应编译失败 | 实际编译通过 | ambient context 约束未生效 | 待反馈开发 |
| AI-ARKTS-013 | Ambient Enum | `AMBIENT_CONST_FAIL_014_enum_member_initializer.d.ets`；`AMBIENT_DECL_FAIL_004_enum_member_initializer.ets` | ambient enum 成员带 initializer 未报错 | 应编译失败 | 实际编译通过 | ambient enum initializer 检查缺失 | 待反馈开发 |
| AI-ARKTS-014 | Namespaces / Export | `EXPORT_FAIL_011_exported_implements_unexported_interface.ets` | exported class implements unexported interface 未报错 | 应编译失败 | 实际编译通过 | 导出实体类型可见性检查缺失 | 待反馈开发 |
| AI-ARKTS-015 | Namespaces / Export | `EXPORT_FAIL_012_export_type_value_binding.ets` | `export type` 绑定值声明未报错 | 应编译失败 | 实际编译通过 | type-only export 约束缺失 | 待反馈开发 |
| AI-ARKTS-016 | Namespaces / Export | `EXPORT_FAIL_020_exported_interface_extends_unexported.ets` | exported interface extends unexported interface 未报错 | 应编译失败 | 实际编译通过 | 导出接口继承可见性检查缺失 | 待反馈开发 |
| AI-ARKTS-017 | Semantics / Overloading | `OVERLOAD_PASS_027_declared_receiver_type_function_body.ets` | 函数体内 `let base: Base = derived` 后，`base.pick(int)` 实际选择 `Derived` overload set | 按主流静态语言预期应返回 `base-number` | 实际返回 `derived-int`，运行断言失败 | overload resolution 与主流静态语言差异；顶层/函数体不一致 | 待反馈/待规范确认 |
| AI-ARKTS-018 | Types / Tuple | `TUPLE_PASS_004_instanceof_element_type_false.ets` | `[number, string] instanceof [number, number]` 编译期判断 false，但运行期返回 true | 应返回 `false` | 实际返回 `true` | tuple `instanceof` 运行时元素类型检查缺失 | 待反馈开发 |
| AI-ARKTS-019 | Enumerations | `ENUM_FAIL_022_long_implicit_after_int_seed.ets` | enum implicit successor after int seed overflow 未被拒绝 | 应编译失败 | 实际编译通过 | enum 隐式后继溢出检查缺失 | 待确认/待反馈 |

## 用例暴露数统计

| 模块 | 不符合预期用例数 |
|---|---:|
| Semantics / nullish overload | 1 |
| Classes / field override | 1 |
| Classes / static member inheritance | 2 |
| Experimental / callable `$_instantiate` | 3 |
| Types / Any | 2 |
| Generics / 5.2.3 | 2 |
| Namespaces / Ambient const / declare | 3 |
| Namespaces / Export | 3 |
| Semantics / Overloading | 2 |
| Types / Tuple | 1 |
| Enumerations | 1 |
| **合计** | **21** |

## 去重说明

- `AMBIENT_CONST_FAIL_014_enum_member_initializer.d.ets` 与 `AMBIENT_DECL_FAIL_004_enum_member_initializer.ets` 属于同一类 ambient enum initializer 检查缺失，独立问题数按 1 类统计。
- `STATIC_FAIL_006_static_overload_set_excludes_base.ets` 与 `OVERLOAD_FAIL_026_static_method_not_inherited_for_overload.ets` 属于同一类 static overload set 错误包含父类 static 方法，独立问题数按 1 类统计。
- `STATIC_FAIL_005_child_static_no_fallback_to_base_signature.ets` 与 static overload set 问题同属 static 继承链边界，但表现分别为普通 static 调用回退和 overload set 回退，暂按 2 类问题记录。

## 后续更新模板

新增问题时复制以下模板追加到“问题汇总表”：

```text
| AI-ARKTS-XXX | 模块 | 关联用例/报告 | 问题现象 | 预期 | 实际 | 问题性质 | 状态 |
```


## 追加记录

| ID | 模块 | 关联用例/报告 | 问题现象 | 预期 | 实际 | 问题性质 | 状态 |
|---|---|---|---|---|---|---|---|
| AI-ARKTS-020 | Classes / Static Initialization Block | `Classes/ets_cases/StaticInitializationBlock/known-issues/STATIC_BLOCK_KNOWN_ISSUE_001_bare_return_in_static_block_compiles.ets` | static initialization block 中裸 `return` 编译通过 | 应编译失败；`return` 语句上下文应限制在 function/method/constructor/lambda | `es2panda` 编译成功；`return 1` 可被拒绝但裸 `return` 未拒绝 | static block 控制流检查漏检 | 待反馈开发 |

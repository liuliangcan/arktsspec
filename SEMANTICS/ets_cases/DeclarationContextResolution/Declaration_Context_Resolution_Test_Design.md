# 声明上下文与使用上下文解析测试设计

## 测试目标

验证 ArkTS 静态编译器在跨模块场景下区分声明上下文与使用上下文：

- 声明处的默认值、初始化器、overload 成员签名依赖，应在声明模块解析。
- 使用处只导入公开实体时，不应被迫导入公开实体内部默认值或签名所依赖的 enum、const、helper type。
- 使用处显式写出的表达式或类型名，必须在使用处可访问。
- 错误定位应符合来源：声明内部错误定位声明文件，使用处显式引用错误定位使用文件。

## 规范关联

- `spec/annotations.md`：注解字段允许 enum、数组默认值；带默认值字段可省略；注解可导入导出。
- `spec/modules.md`：导入实体后才在当前模块可访问。
- `spec/semantics.md`：名称解析、可访问性、调用解析、overload 解析应使用正确上下文。
- `spec/classes.md`：字段初始化器、构造函数、方法属于类声明语义。
- `spec/expressions.md`：默认值表达式、字段初始化器、调用实参均受各自语义上下文约束。

## 用例分组

| 分组 | 用例 | 预期 | 目的 |
|---|---|---|---|
| 函数默认参数 | `DCR_PASS_001_function_default_enum_private_import.ets` | 编译通过 | 调用省略参数，默认值 enum 在函数声明模块解析 |
| 函数默认参数 | `DCR_PASS_002_function_default_const_private_import.ets` | 编译通过 | 默认值 const 在函数声明模块解析 |
| 构造函数默认参数 | `DCR_PASS_003_constructor_default_enum_private_import.ets` | 编译通过 | 外部 `new C()` 不需要导入构造默认值 enum |
| 构造函数默认参数 | `DCR_PASS_004_super_constructor_default_enum_private_import.ets` | 编译通过 | 子类 `super()` 触发父构造默认参数 |
| 字段初始化器 | `DCR_PASS_005_field_initializer_enum_private_import.ets` | 编译通过 | 实例字段与 static 字段初始化器在类声明模块解析 |
| 方法默认参数 | `DCR_PASS_006_method_default_enum_private_import.ets` | 编译通过 | 外部调用方法省略参数 |
| overload | `DCR_PASS_007_overload_signature_enum_private_import.ets` | 编译通过 | overload 集合内部成员签名引用声明模块 enum |
| 函数负向 | `DCR_FAIL_001_function_explicit_enum_without_import.ets` | 编译失败 | 使用处显式引用未导入 enum 成员 |
| 构造负向 | `DCR_FAIL_002_constructor_explicit_enum_without_import.ets` | 编译失败 | `new C(E.member)` 未导入 enum |
| 方法负向 | `DCR_FAIL_003_method_explicit_enum_without_import.ets` | 编译失败 | 方法调用显式传未导入 enum |
| 字段负向 | `DCR_FAIL_004_use_site_field_initializer_without_import.ets` | 编译失败 | 使用模块新声明字段显式引用未导入 enum |
| overload 负向 | `DCR_FAIL_005_overload_explicit_enum_without_import.ets` | 编译失败 | overload 调用显式传未导入 enum |
| 注解默认值 | `DCR_PASS_008_annotation_enum_default_private_import.ets` | 编译通过 | 注解 enum 默认值在声明模块解析 |
| 注解默认值 | `DCR_PASS_010_annotation_enum_array_default_private_import.ets` | 编译通过 | 注解 enum[] 默认值在声明模块解析 |
| 方法默认参数 | `DCR_PASS_011_method_inherited_default_via_base_type.ets` | 编译通过 | 子类继承/override 后通过父类类型调用省略默认参数 |
| 方法默认参数 | `DCR_PASS_012_method_override_own_default_private_import.ets` | 编译通过 | override 方法自身默认值引用声明模块 enum |
| import 方式 | `DCR_PASS_013_namespace_import_function_default.ets` | 编译通过 | namespace import 公开函数，默认值依赖不要求使用处导入 |
| import 方式 | `DCR_PASS_014_rename_import_function_default.ets` | 编译通过 | rename import 公开函数，默认值依赖不要求使用处导入 |
| type alias / union | `DCR_PASS_015_type_alias_public_union_without_import_members.ets` | 编译通过 | union 成员类型已导出但使用处不导入成员类型 |
| 泛型默认类型 | `DCR_PASS_016_generic_default_public_type_without_import.ets` | 编译通过 | 泛型默认类型已导出但使用处不导入默认类型 |
| ambient | `DCR_PASS_017_ambient_annotation_default_enum_import.ets` | 编译通过 | ambient 注解默认 enum 一致声明的单文件使用 |
| 注解负向 | `DCR_FAIL_006_annotation_explicit_enum_without_import.ets` | 编译失败 | 使用处显式写未导入 enum 成员 |
| const 负向 | `DCR_FAIL_007_function_explicit_const_without_import.ets` | 编译失败 | 使用处显式写未导入 const |
| class 负向 | `DCR_FAIL_008_use_site_class_type_without_import.ets` | 编译失败 | 使用处显式写未导入 class 类型 |
| interface 负向 | `DCR_FAIL_009_use_site_interface_type_without_import.ets` | 编译失败 | 使用处显式写未导入 interface 类型 |
| type alias 负向 | `DCR_FAIL_010_use_site_type_alias_without_import.ets` | 编译失败 | 使用处显式写未导入 type alias |
| 泛型负向 | `DCR_FAIL_011_generic_explicit_private_type_without_import.ets` | 编译失败 | 使用处显式写未导入泛型参数类型 |
| 导出约束负向 | `DCR_FAIL_012_type_alias_export_private_type.ets` | 编译失败 | 导出 type alias 暴露非导出类型 |
| 导出约束负向 | `DCR_FAIL_013_generic_default_private_type_export.ets` | 编译失败 | 导出泛型默认类型引用非导出类型 |

## Known Issue 与暂缓项

- `DCR_KNOWN_ISSUE_001_annotation_const_default_rejected.ets`：注解字段默认值引用 `const int` 当前输出 `ESE0012 Invalid value for annotation field, expected a constant literal`，需要确认 spec 中“constant expression”是否应包含 `const`。
- ambient/link：`.d.ets` 与实现文件默认值不一致的检查不能仅靠单文件 `es2panda` 证明，后续需要用 arklink/link 流程验证。

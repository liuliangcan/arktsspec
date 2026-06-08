# Ambient Declaration Import Usage 测试设计

## 1. 测试目标

补充 ArkTS 静态规范中“导入声明文件中的类型和值声明后使用”的覆盖，包括：

- `export declare class`
- `export declare function`
- `export declare const` / `export declare let`
- `export declare enum`
- `export declare namespace`
- `export type`
- 泛型 interface / class / function
- ambient interface 继承与 default method

## 2. 规范依据

依据 `spec/ambients.md`：

- ambient declaration 表示实体在其他位置声明，当前上下文只使用其类型信息。
- ambient 变量/常量必须显式写类型，且不能有初始化器。
- ambient function 必须显式写返回类型，不能有函数体，参数不能有默认值，不能使用 `async`。
- ambient class 的字段不能有初始化器，constructor/method/accessor 不能有方法体。
- ambient enum 成员不能有初始化器。
- ambient namespace 只允许通过限定名访问其导出的实体。
- ambient interface 的 `default` 方法表示非 ambient interface 中存在默认实现。

依据 `spec/modules.md`：

- 模块导出的声明可被其他模块 import 使用。
- exported declaration 的可访问签名中使用的实体也必须可导出。

## 3. 设计维度

| 编号 | 覆盖点 | 用例 |
| --- | --- | --- |
| 1 | 导入 declare class/function/const/let | `AMBIENT_DECL_PASS_001_import_class_function_variable.ets` |
| 2 | 导入 declare enum/namespace/type alias | `AMBIENT_DECL_PASS_002_import_enum_namespace_type_alias.ets` |
| 3 | 导入泛型 interface/class/function | `AMBIENT_DECL_PASS_003_import_generic_declarations.ets` |
| 4 | 导入 interface extends/default 后对象字面量实现 | `AMBIENT_DECL_PASS_004_import_interface_extends_object_literal.ets` |
| 5 | ambient 变量/常量非法初始化器 | `AMBIENT_DECL_FAIL_001_variable_initializer.ets` |
| 6 | ambient function 缺失返回类型/带默认参数/带函数体 | `AMBIENT_DECL_FAIL_002_invalid_function_declaration.ets` |
| 7 | ambient class 字段初始化器/方法体非法 | `AMBIENT_DECL_FAIL_003_invalid_class_member.ets` |
| 8 | ambient enum 成员初始化器非法 | `AMBIENT_DECL_FAIL_004_enum_member_initializer.ets` |
| 9 | 对象字面量缺失继承来的非 default 方法 | `AMBIENT_DECL_FAIL_005_missing_inherited_interface_method.ets` |

## 4. 预期结论

- 正向用例应编译通过。由于 `.d.ets` 仅提供 ambient 类型信息，若运行环境未加载对应非 ambient 实现模块，运行阶段可能出现链接失败；这不影响编译期语义用例的有效性。
- 负向用例应编译失败，并命中对应 ambient declaration 规则。

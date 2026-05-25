# ArkTS声明文件常量禁止赋值测试设计

## 规范依据

- `spec/ambients.md`：
  - ambient declaration 只提供类型信息，不包含可执行代码。
  - ambient variables、constants、enumerations 不能有 initializer。
  - ambient constant/variable 必须显式声明类型，且不能有 initializer，否则编译期报错。
- `spec/modules.md`：
  - exported declaration 的显式类型与显式导出约束同样适用于 ambient declarations。

## 测试设计脑图

```text
声明文件常量禁止赋值
├─ 1. 顶层declare常量
│  ├─ PASS：declare const c: int
│  ├─ PASS：export declare const c: int
│  ├─ FAIL：declare const c: int = 1
│  └─ FAIL：export declare const c: int = 1
├─ 2. 顶层declare变量
│  ├─ PASS：declare let v: string
│  ├─ FAIL：declare let v: string = "x"
│  └─ FAIL：declare const c 缺少显式类型
├─ 3. ambient namespace
│  ├─ PASS：declare namespace N { const c: int; let v: string }
│  ├─ FAIL：declare namespace N { const c: int = 1 }
│  └─ FAIL：declare namespace N { let v: string = "x" }
├─ 4. ambient class field
│  ├─ PASS：declare class C { static value: int; field: string }
│  ├─ FAIL：declare class C { static value: int = 1 }
│  └─ FAIL：declare class C { field: string = "x" }
└─ 5. 声明文件导入使用
   ├─ PASS：从合法 .d.ets import const/let/type 后仅用于类型检查
   └─ FAIL：非法 .d.ets 中常量赋值即使被 import 也应编译失败
├─ 6. .d.ets声明实体类型
│  ├─ PASS：declare function 仅声明签名，无函数体
│  ├─ PASS：declare class 声明字段、构造器、方法，无初始化和方法体
│  ├─ PASS：declare interface 声明普通方法和 default 方法标记
│  ├─ PASS：declare enum 声明成员但无 initializer
│  └─ PASS：declare namespace 内声明 const/let/function/class/interface/enum
├─ 7. ambient-only .ets源文件
│  ├─ PASS：.ets 中全部为 declare 声明
│  └─ FAIL：顶层 ambient declaration 与普通实现声明混用
├─ 8. ambient可调用与索引签名
│  ├─ PASS：declare class 中声明多个 call signatures
│  └─ PASS：declare class 中声明 indexer
├─ 9. ambient函数和方法实现限制
│  ├─ FAIL：declare function 带函数体
│  ├─ FAIL：declare function 缺少显式返回类型
│  ├─ FAIL：declare function 参数带默认值
│  └─ FAIL：declare class method 带方法体
└─ 10. ambient上下文语法限制
   ├─ FAIL：declare enum member 带 initializer
   └─ FAIL：declare namespace 内重复使用 declare
```

## 验证策略

- `.d.ets` 文件作为声明文件资源，负向声明文件可直接编译或由 consumer import 触发编译。
- `compile-pass` 覆盖合法 ambient const/let/function/class/interface/enum/namespace/callable/indexer 声明。
- `compile-fail` 覆盖 const、let、namespace 成员、class field 的 initializer 禁止场景，以及函数体、默认参数、缺少返回类型、重复 declare、ambient 混用等禁止场景。
- 如果 WSL 实际编译行为与规范不一致，在用例和运行报告中标记 `KNOWN_ISSUE`，用于反馈开发。

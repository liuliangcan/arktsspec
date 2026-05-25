# ArkTS导出实体类型显式约束测试设计

## 规范依据

- `spec/modules.md` 的 `Exported Declarations`：
  - 导出函数、变量、常量、导出类 public/protected 成员、默认接口方法、接口 getter/setter 必须在适用位置显式设置类型。
  - “类型”不仅指返回类型，还包括完整签名中的参数类型。
  - 导出 getter 必须显式声明返回类型；setter 没有返回类型，但 setter 参数类型必须显式声明。
  - 通过 `export` 修饰符或 `export` directive 导出的声明都适用导出声明限制。

## 测试设计脑图

```text
ArkTS导出实体类型显式约束
├─ 1. 顶层变量与常量
│  ├─ PASS：export let a: int = 1
│  ├─ PASS：export const c: string = "x"
│  ├─ PASS：let a: int = 1; export { a }
│  ├─ FAIL：export let a = 1
│  ├─ FAIL：export const c = "x"
│  └─ FAIL：let a = 1; export { a }
├─ 2. 顶层函数
│  ├─ PASS：export function f(p: int): int
│  ├─ PASS：function f(p: int): int; export { f }
│  ├─ FAIL：export function f(p: int) 缺少返回类型
│  ├─ FAIL：export function f(p): int 缺少参数类型
│  └─ FAIL：function f(p: int) 后再 export { f }，导出后仍需显式返回类型
├─ 3. 导出类 public/protected 字段
│  ├─ PASS：export class C { public value: int = 1 }
│  ├─ PASS：export class C { protected value: int = 1 }
│  ├─ PASS：export class C { private value = 1 }，private 不属于导出 API
│  ├─ FAIL：export class C { public value = 1 }
│  └─ FAIL：export class C { protected value = 1 }
├─ 4. 导出类 public/protected 方法
│  ├─ PASS：public method(p: int): int
│  ├─ PASS：protected method(p: int): int
│  ├─ FAIL：public method(p: int) 缺少返回类型
│  ├─ FAIL：protected method(p: int) 缺少返回类型
│  └─ FAIL：public method(p): int 缺少参数类型
├─ 5. 导出类访问器
│  ├─ PASS：get value(): int
│  ├─ PASS：set value(v: int)
│  ├─ FAIL：get value() 缺少返回类型
│  └─ FAIL：set value(v) 缺少参数类型
├─ 6. 导出接口成员
│  ├─ PASS：method(p: int): int
│  ├─ PASS：默认接口方法 foo(p: string): string
│  ├─ PASS：get value(): int / set value(v: int)
│  ├─ FAIL：method(p: int) 缺少返回类型
│  ├─ FAIL：default method 缺少返回类型
│  ├─ FAIL：getter 缺少返回类型
│  └─ FAIL：setter 缺少参数类型
└─ 7. namespace 中导出实体
   ├─ PASS：namespace 中 export let / const / function 显式类型
   ├─ FAIL：namespace 中 export let 缺少类型
   └─ FAIL：namespace 中 export function 缺少返回类型
```

## 验证策略

- `compile-pass`：应编译通过。
- `compile-fail`：应编译失败，并通过 `@expect-error` 标注预期错误。
- 若 WSL 实际编译结果与规范不一致，在运行报告中标记 `KNOWN_ISSUE`，用于反馈开发。

# ArkTS静态规范禁止隐式导出测试设计脑图

## 规范依据

- `spec/modules.md`：模块内变量、函数、类、接口等声明未显式导出时，仅在模块作用域内可访问；跨模块使用必须先导入已导出的声明。
- `spec/modules.md`：namespace 内声明未显式导出时，不能通过限定名访问；namespace 跨模块使用时，namespace 本身及目标成员都必须显式导出。
- `spec/modules.md`：导出声明必须显式声明类型或返回类型；导出 API 的签名不能包含未导出实体。
- `spec/build_system.md`：模块可见性由 module header 中的 `export` 决定；未导出的模块属于包内部模块。

```text
ArkTS静态规范：禁止隐式导出
├─ 1. 顶层声明默认不导出
│  ├─ PASS：显式 export 后可被其他模块 import
│  ├─ FAIL：未 export 的 class 被 import
│  ├─ FAIL：未 export 的 interface 被 import
│  ├─ FAIL：未 export 的 function 被 import
│  ├─ FAIL：未 export 的 let / const 被 import
│  ├─ FAIL：未 export 的 enum 被 import
│  └─ FAIL：未 export 的 type alias 被 import
├─ 2. selective export
│  ├─ PASS：export { A } 后 import { A }
│  ├─ PASS：export { A as B } 后 import { B }
│  ├─ FAIL：export { A as B } 后 import { A }
│  ├─ FAIL：export 不存在声明
│  └─ FAIL：重复导出名或不可区分导出名
├─ 3. single export
│  ├─ PASS：export A
│  ├─ PASS：export type A
│  ├─ FAIL：export type 引用值声明
│  └─ FAIL：export 未声明标识符
├─ 4. default export
│  ├─ PASS：export default A
│  ├─ PASS：export { A as default }
│  ├─ PASS：export default expression
│  ├─ FAIL：多个 default export
│  └─ FAIL：未 default export 却使用默认导入
├─ 5. re-export
│  ├─ PASS：export * from 只转导源模块已导出声明
│  ├─ PASS：export { A } from 转导已导出声明
│  ├─ PASS：export { A as B } from 转导并重命名
│  ├─ FAIL：re-export 源模块未导出声明
│  ├─ FAIL：export * 不应转导源模块未导出声明
│  ├─ FAIL：re-export importPath 指向当前文件
│  └─ FAIL：re-export 后导出名冲突
├─ 6. namespace 不隐式导出
│  ├─ PASS：namespace 内显式 export 成员可通过 NS.x 访问
│  ├─ PASS：namespace 内部可用非限定名访问本 namespace 未导出成员
│  ├─ FAIL：namespace 内未 export 成员通过 NS.x 访问
│  ├─ FAIL：export namespace 中未 export 成员被外部访问
│  ├─ FAIL：跨模块使用未 export namespace
│  └─ FAIL：namespace 合并时 export 与 non-export 同名冲突
├─ 7. 嵌套 namespace 导出链
│  ├─ PASS：Outer、Inner、成员均 export 时可访问
│  ├─ FAIL：Outer 未 export
│  ├─ FAIL：Inner 未 export
│  └─ FAIL：目标成员未 export
├─ 8. 导出声明显式类型约束
│  ├─ PASS：export let a: int = 1
│  ├─ FAIL：export let a = 1
│  ├─ PASS：export function f(): int
│  ├─ FAIL：export function f() 未显式返回类型
│  ├─ PASS：export getter 带显式返回类型
│  └─ FAIL：export getter 未显式返回类型
├─ 9. 导出 API 不泄漏未导出类型
│  ├─ FAIL：export let v: UnexportedClass
│  ├─ FAIL：export function f(p: UnexportedClass)
│  ├─ FAIL：export function f(): UnexportedClass
│  ├─ FAIL：export class public/protected field 使用未导出类型
│  ├─ FAIL：export class public/protected method 签名使用未导出类型
│  └─ PASS：private 成员使用未导出类型不暴露公共 API
├─ 10. 泛型导出约束
│  ├─ PASS：export class G<T>
│  ├─ FAIL：export class G<T extends Unexported>
│  ├─ FAIL：export class G<T = Unexported>
│  ├─ FAIL：export function f<T extends Unexported>()
│  └─ FAIL：export type A = Box<Unexported>
├─ 11. 导出继承与实现链
│  ├─ PASS：export class D extends ExportedBase
│  ├─ FAIL：export class D extends UnexportedBase
│  ├─ PASS：export interface I extends ExportedInterface
│  ├─ FAIL：export interface I extends UnexportedInterface
│  ├─ PASS：export class D implements ExportedInterface
│  └─ FAIL：export class D implements UnexportedInterface
└─ 12. annotation / overload 导出
   ├─ FAIL：导出声明使用未导出 annotation
   ├─ FAIL：导出 annotation 成员类型使用未导出类型
   └─ FAIL：导出 overload 包含未导出实体
```

## 用例组织

- 正向用例：`compile-pass/`
- 负向用例：`compile-fail/`
- 跨文件导出用例使用 `*_provider.ets` 与 `*_consumer.ets` 成对命名。
- 负向用例中的 `@expect-error` 先按规范原因标注，后续可根据 WSL 实际编译日志替换为精确错误码和错误信息。

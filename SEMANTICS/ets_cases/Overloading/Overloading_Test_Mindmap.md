# ArkTS 静态语言 Overloading 测试设计脑图

## 规范依据

- `spec/semantics.md`：Overloading 是编译期按名称多态，支持 implicit overloading 与 explicit overloading。
- `spec/semantics.md`：overload resolution 按 overload set 顺序执行 first-match，返回类型不参与重载解析。
- `spec/semantics.md`：overload-equivalent 签名只比较参数个数和参数 effective signature type，返回类型不影响等价性。
- `spec/semantics.md`：模块级名称 `main` 禁止重载。
- `spec/semantics.md`：explicit overload 的列表顺序决定 overload set 顺序，explicit overload 的文本位置不影响顺序。
- `spec/semantics.md`：接口方法 overload set 顺序为当前接口本地方法优先，然后按直接父接口 `extends` 顺序追加，重复覆盖项不再加入。
- `spec/semantics.md`：类实例方法 overload set 顺序为当前类本地方法优先，然后直接父类，再直接父接口；非直接父类型不单独参与。
- 本目录新增“主流静态语言对照预期”场景：不考虑 smart cast 时，method call 的 receiver 声明类型应决定 overload set。

```text
ArkTS Overloading 全量测试设计
├─ 1. 基本函数重载
│  ├─ PASS：同名函数不同参数类型
│  ├─ PASS：同名函数不同参数个数
│  ├─ FAIL：无匹配调用签名
│  └─ FAIL：非泛型隐式重载等价签名报错
├─ 2. 基本方法重载
│  ├─ PASS：类实例同名方法不同签名
│  ├─ PASS：接口同名方法不同签名，类实现后可调用
│  ├─ FAIL：方法 Array<T> 类型实参擦除后等价
│  └─ FAIL：显式 overload 引用不存在/不可访问/隐式重载方法名
├─ 3. 构造函数重载
│  ├─ PASS：多个 unnamed constructor 按实参解析
│  ├─ FAIL：无匹配构造器签名
│  └─ FAIL：constructor Array<T> 类型实参擦除后等价
├─ 4. main 禁止重载
│  └─ FAIL：模块级多个 main 报 `ESE0373 Main overload is not enabled`
├─ 5. 等价签名检查
│  ├─ FAIL：`Array<string>` 与 `Array<int>` effective signature type 等价
│  ├─ FAIL：function type 参数擦除后等价
│  ├─ FAIL：tuple 同长度但元素类型不同，effective signature type 等价
│  └─ FAIL：只返回类型不同不能构成重载
├─ 6. 泛型实例化
│  ├─ PASS：泛型与非泛型实例化后等价时不报重复声明
│  └─ PASS：泛型与非泛型等价时按文本顺序选择
├─ 7. first-match 与 warning
│  ├─ PASS：先匹配宽类型会遮蔽后续窄类型
│  └─ PASS_WITH_WARNING：后续 overload 永远不可达产生 `W2323`
├─ 8. 显式 overload 顺序
│  ├─ PASS：overload list 顺序影响调用结果
│  ├─ PASS：显式 overload 文本位置不影响 overload set 顺序
│  └─ FAIL：显式列表中的同名项不能展开为隐式组
├─ 9. 接口继承 overload set
│  ├─ PASS：当前接口方法优先
│  ├─ PASS：父接口按 extends 顺序追加
│  └─ PASS：override 后父接口方法不重复加入
├─ 10. 类实例方法继承 overload set
│  ├─ PASS：当前类 > 父类 > 接口
│  ├─ PASS：只考虑 direct supertypes
│  └─ PASS：子类本地 overload 可重排父类 overload 选择顺序
├─ 11. 声明 receiver 类型参与 overload resolution
│  ├─ PASS：顶层语句中 `let b: Base = d`，`b.pick(int)` 按 Base overload set 选择 `pickNumber(number)`
│  └─ KNOWN_ISSUE：函数体中同样场景当前实际选择 Derived overload set，返回 `derived-int`
├─ 12. 类静态方法
│  ├─ PASS：当前类 static overload 正常解析
│  ├─ FAIL：static overload 引用非 static 方法
│  └─ KNOWN_ISSUE：规范要求 static 不继承，只看当前类；当前编译器仍回退解析父类 static 方法
├─ 13. receiver 函数
│  ├─ PASS：receiver function 可作为普通函数 overload 调用
│  ├─ PASS：method call 中存在实例方法和 import alias receiver function 时，优先实例方法
│  ├─ FAIL：显式 overload 不能使用 receiver method-call 语法调用
│  └─ FAIL：同作用域 receiver function 与 public 实例方法同名报 `ESE0081`
├─ 14. overload + override
│  ├─ PASS：编译期按静态类型选择签名，运行期按实际对象 override 分派
│  └─ PASS：super/static 调用不发生 override 动态分派
├─ 15. ambient overload
│  ├─ PASS：declare function + declare overload
│  ├─ PASS：declare class 方法 overload
│  ├─ FAIL：ambient overload 引用不存在声明
│  └─ FAIL：ambient function Array<T> 等价签名报重复签名错误
└─ 16. overload 与 union common member
   ├─ PASS：union 中同名普通方法可访问
   └─ FAIL：union common member 为 overload 时访问报错
```

## 本轮补充用例

- `compile-pass/OVERLOAD_PASS_026_declared_receiver_type_top_level.ets`：按主流静态语言预期验证顶层语句中 receiver 声明类型决定 overload set。
- `compile-pass/OVERLOAD_PASS_027_declared_receiver_type_function_body.ets`：按主流静态语言预期验证函数体内 receiver 声明类型决定 overload set；当前 ArkTS 实际返回 `derived-int`，标记为 `KNOWN_ISSUE` 待反馈。

## 用例组织

- `compile-pass/`：编译通过用例，使用 `arktest.assertEQ` 验证解析和分派结果。
- `compile-fail/`：编译失败用例，使用 `@expect-error` 或 `KNOWN_ISSUE` 标记实际结果。
- 多文件场景使用 provider/consumer 拆分，避免单文件同名冲突影响目标测试点。

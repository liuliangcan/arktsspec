# ArkTS静态语言重载测试设计脑图

## 规范依据

- `spec/experimental.md`：ArkTS 支持函数、方法、构造器的常规隐式重载，以及 `overload` 显式重载声明；显式重载声明定义有序 overload set，调用时按列表顺序选择第一个适用实体。
- `spec/semantics.md`：重载解析在函数调用、方法调用、构造器调用中使用；返回类型不参与重载解析；overload-equivalent 签名按参数个数和参数 effective signature type 判断，返回类型不影响等价性。
- `spec/semantics.md`：类/接口方法 overload set 会合并本地方法、直接父类、直接父接口；本地方法优先，直接父类型按声明顺序追加，重复覆盖项只保留一次。
- `spec/ambients.md`：ambient overload function/method declaration 与普通显式 overload 语法和语义一致。
- `spec/types.md`：union 的 common member 访问中，如果某个成员名是 overload，则访问该成员应编译时报错。

```text
ArkTS重载全面测试设计
├─ 1. 隐式函数重载
│  ├─ PASS：同名函数不同参数类型，按实参类型解析
│  ├─ PASS：同名函数不同参数个数，按实参数量解析
│  ├─ FAIL：无匹配参数类型
│  └─ FAIL：overload-equivalent 参数签名重复
├─ 2. 显式函数重载
│  ├─ PASS：overload name { f1, f2 } 按列表顺序解析
│  ├─ PASS：显式 overload 中实体仍可直接调用
│  ├─ PASS：泛型函数参与 overload，显式类型实参筛选候选
│  ├─ FAIL：列表标识符不存在
│  ├─ FAIL：列表标识符指向非函数实体
│  ├─ FAIL：列表标识符指向隐式重载函数名
│  ├─ FAIL：显式 overload 名与函数同名但该函数未列入列表
│  └─ FAIL：export overload 包含未 export 函数
├─ 3. 重载解析规则
│  ├─ PASS：第一个适用签名被选择，后续适用签名不再检查
│  ├─ FAIL：返回类型不参与解析，选中签名后赋值目标类型不兼容时报错
│  └─ PASS：optional/rest 参数参与适用性判断
├─ 4. 类实例方法重载
│  ├─ PASS：隐式实例方法重载
│  ├─ PASS：显式实例方法 overload
│  ├─ PASS：子类本地 overload 优先于父类 overload
│  ├─ FAIL：显式 overload 引用不存在方法
│  ├─ FAIL：显式 overload 引用隐式重载方法名
│  ├─ FAIL：public overload 列表包含 protected/private 方法
│  └─ FAIL：overload 与同名方法同名但未列入该方法
├─ 5. 类静态方法重载
│  ├─ PASS：static overload 仅包含 static 方法
│  ├─ FAIL：static overload 引用非 static 方法
│  └─ FAIL：非 static overload 引用 static 方法
├─ 6. 接口方法重载
│  ├─ PASS：接口显式 overload，类实现后可调用
│  ├─ PASS：类可继承接口 overload，不重新声明
│  ├─ PASS：类覆盖接口 overload 时必须包含全部接口方法
│  └─ FAIL：类覆盖接口 overload 但遗漏接口 overload 方法
├─ 7. 构造器重载
│  ├─ PASS：多个 constructor 按实参解析
│  └─ FAIL：无匹配构造器参数
├─ 8. ambient overload
│  ├─ PASS：declare function + declare overload
│  ├─ PASS：declare class 方法 overload
│  └─ FAIL：ambient overload 引用不存在声明
├─ 9. overload 与 union common member
│  ├─ PASS：union 中同名普通方法可访问
│  └─ FAIL：union 中某成员的同名方法为 overload 时，common member 访问报错
└─ 10. 函数 with receiver 与 overload
   ├─ PASS：receiver function 可作为普通函数 overload 调用
   └─ FAIL：显式 overload 不能使用 receiver method-call 语法调用
├─ 11. 脱离TypeScript语义的overload-equivalent签名
│  ├─ PASS：参数个数不同，不构成 overload-equivalent，可正常重载
│  ├─ PASS：显式 overload 中不同名称实体即使签名擦除后等价，也不触发重复声明错误
│  ├─ PASS：generic 与 non-generic 隐式重载擦除后等价时，不报重复声明，按文本顺序选择
│  ├─ PASS：generic class method 实例化后与 non-generic method 等价时，按文本顺序选择
│  ├─ FAIL：function type 参数签名擦除后等价，返回类型差异不影响等价性
│  ├─ FAIL：tuple 同长度但元素类型不同，effective signature type 等价
│  ├─ FAIL：实例方法 Array<T> 类型实参擦除后等价
│  ├─ FAIL：静态方法 Array<T> 类型实参擦除后等价
│  ├─ FAIL：构造器 Array<T> 类型实参擦除后等价
│  └─ FAIL：ambient function Array<T> 类型实参擦除后等价
```

## 用例组织

- `compile-pass/`：编译通过并尽量使用 `arktest.assertEQ` 验证解析结果。
- `compile-fail/`：编译失败，用 `@expect-error` 标记，后续按 WSL 实际日志回填错误码。
- `ambient` 相关用例使用 `.d.ets` 资源文件和 consumer 文件组合验证。

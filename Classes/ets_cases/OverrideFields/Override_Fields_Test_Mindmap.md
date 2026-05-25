# ArkTS静态语言 Override Fields 测试设计脑图

## 规范依据

- `spec/classes.md`：`Override Fields`
  - 子类可以用同名、同类型 instance field 覆盖父类 instance field。
  - 新声明不会向 class type 新增字段，只允许改变字段初始化。
  - `override` 字段如果没有覆盖到父类字段，编译时报错。
  - `static` 不能与 `override` field 一起用于字段覆盖。
  - 覆盖字段与被覆盖字段类型必须相同。
  - 覆盖字段与被覆盖字段访问修饰符必须相同。
  - 被覆盖字段必须显式初始化，不能依赖默认值。
  - 被覆盖字段的 initializer 会保留执行，通常在父类构造器上下文中初始化。
  - 父类 field 不能被子类同名 getter/setter 覆盖。

```text
ArkTS Override Fields 全面测试设计
├─ 1. 基本覆盖关系
│  ├─ PASS：子类同名同类型 public field 覆盖父类 field
│  ├─ PASS：显式 override field 覆盖父类 field
│  ├─ PASS：不写 override 但同名同类型 field 也形成覆盖
│  └─ FAIL：override 标记字段但父类没有同名字段
├─ 2. 类型一致性
│  ├─ PASS：覆盖字段与父类字段类型完全一致
│  ├─ FAIL：覆盖字段类型为父类字段类型的子类型
│  ├─ FAIL：覆盖字段类型为父类字段类型的父类型
│  └─ FAIL：覆盖字段类型完全不同
├─ 3. 访问修饰符一致性
│  ├─ PASS：public 覆盖 public
│  ├─ PASS：protected 覆盖 protected
│  ├─ FAIL：public 覆盖 protected
│  ├─ FAIL：protected 覆盖 public
│  └─ FAIL：private 字段不可作为 accessible override 目标
├─ 4. static 与 instance 边界
│  ├─ FAIL：static override instance field
│  ├─ FAIL：instance override static field
│  └─ PASS：子类 static 同名字段不作为 instance field override 场景处理
├─ 5. 显式初始化要求
│  ├─ PASS：覆盖字段使用 initializer 显式初始化
│  ├─ PASS：覆盖字段在 constructor 中显式初始化
│  ├─ FAIL：覆盖字段无 initializer 且 constructor 未赋值
│  └─ FAIL：即使字段类型有默认值，也不能省略覆盖字段初始化
├─ 6. 初始化顺序与副作用
│  ├─ RUNTIME：父类字段 initializer 被执行
│  ├─ RUNTIME：子类覆盖字段 initializer 被执行
│  └─ RUNTIME：最终字段值应为子类覆盖初始化后的值
├─ 7. 字段与 accessor 冲突
│  ├─ FAIL：子类 getter 覆盖父类 field
│  ├─ FAIL：子类 setter 覆盖父类 field
│  └─ FAIL：子类 getter/setter 同名覆盖父类 field
├─ 8. 多级继承
│  ├─ PASS：Base -> Mid -> Derived 多级同名字段覆盖
│  ├─ PASS：Derived 可覆盖 Mid 已覆盖字段
│  └─ FAIL：任一层类型不一致时报错
├─ 9. 接口属性组合
│  ├─ PASS：子类覆盖父类字段并实现接口属性
│  ├─ RUNTIME：子类引用、父类引用、接口引用读取同一字段值
│  └─ RUNTIME：父类引用写入后，子类/接口引用读取一致
└─ 10. 回归风险
   ├─ RUNTIME：不应出现父类字段槽和子类字段槽分离
   ├─ RUNTIME：get_field(Base) 与 get_prop(Interface) 结果一致
   └─ RUNTIME：set_field(Base) 与 set_prop(Interface) 作用于同一字段
```

## 用例组织

- `compile-pass/`：符合规范的覆盖字段用例。
- `compile-fail/`：违反字段覆盖规则的负向用例。
- `runtime/`：字段覆盖运行时一致性和初始化顺序回归用例。

负向用例中的 `@expect-error` 按 WSL 实际编译日志回填。

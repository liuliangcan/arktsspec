# ArkTS 泛型约束与 5.2.3 隐式泛型实例化测试设计脑图
## Scope

- Primary source:
  - `C:\Users\Administrator\.codex\skills\arkts-static-spec\spec\generics.md`
- Focus:
  - 类型参数约束
  - 约束满足 / 不满足
  - 类型参数依赖
  - 循环约束
  - 带约束的隐式泛型实例化
  - 5.2.3 方法默认类型参数回落

## Mindmap

```mermaid
flowchart LR
  A["ArkTS 泛型约束 + 5.2.3"]
  A --> B["1. 约束基础"]
  A --> C["2. 约束满足与不满足"]
  A --> D["3. 依赖约束"]
  A --> E["4. 循环约束"]
  A --> F["5. 无约束等价 extends Any"]
  A --> G["6. 显式实例化"]
  A --> H["7. 隐式实例化"]
  A --> I["8. 方法默认类型参数回落"]

  B --> B1["T extends Base"]
  B --> B2["T extends Base | Other"]
  B --> B3["T extends 'aa' | 'bb'"]
  B --> B4["T extends keyof A"]
  B --> B5["T 未写约束 == extends Any"]

  C --> C1["Base 满足 Base"]
  C --> C2["Derived 满足 Base"]
  C --> C3["SomeType 不满足 Base"]
  C --> C4["联合约束接受不同分支"]
  C --> C5["字面量约束接受合法成员"]
  C --> C6["keyof 约束接受合法键"]
  C --> C7["非法字面量 / 非法键报错"]

  D --> D1["G<T, S extends T>"]
  D --> D2["G<Base, Derived> 通过"]
  D --> D3["G<Base, Base> 通过"]
  D --> D4["G<Base, SomeType> 失败"]
  D --> D5["T, S extends T, R extends S"]

  E --> E1["T extends T"]
  E --> E2["T extends R, R extends T"]
  E --> E3["T extends R, R extends T | undefined"]

  F --> F1["默认约束是 Any"]
  F --> F2["无字段可用"]
  F --> F3["无方法可用"]
  F --> F4["T 与 T extends Any 行为一致"]

  G --> G1["显式类型实参满足约束"]
  G --> G2["显式类型实参数量正确"]
  G --> G3["显式类型实参数量不足"]
  G --> G4["显式类型实参数量过多"]
  G --> G5["方法级显式类型实参满足 / 不满足约束"]

  H --> H1["函数参数推断类型实参"]
  H --> H2["带约束的隐式推断"]
  H --> H3["无法推断时报错"]
  H --> H4["仅泛型函数和方法适用"]

  I --> I1["class A<T extends Base>"]
  I --> I2["bar<U = T>() 无推断源"]
  I --> I3["foo<U = T>(p: U) 有推断源"]
  I --> I4["显式实例化覆盖默认值"]
```

## Core Design Points

1. 未声明约束的类型参数，默认约束为 `Any`。
2. 类型实参必须是约束类型的子类型。
3. 后置类型参数可以依赖前置类型参数。
4. 直接或间接循环约束必须报编译错误。
5. 隐式泛型实例化仅适用于泛型函数和泛型方法。
6. 无法推断类型实参时必须报编译错误。
7. 对泛型类 / 接口的方法，如果方法自有类型参数默认值等于外层类型参数，且没有推断信息，则回落到外层当前类型实参。

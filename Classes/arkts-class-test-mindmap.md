# ArkTS 静态 Class 全量测试设计脑图

> 依据：`arkts-static-spec/spec/classes.md`，并关联 `interfaces.md`、`semantics.md`、`expressions.md` 中与 class 交叉的规则。
>
> 目标：覆盖 ArkTS 静态规范 Class 章节中所有类声明、成员、访问控制、字段、方法、访问器、构造器、继承、实现、初始化、覆盖、错误边界与 experimental 特性测试点。

## 0. 总体测试范围

- **Class Declarations**：类声明、类体、空类、成员组合、class scope、声明实体唯一性。
- **Abstract Classes**：抽象类、抽象方法、非抽象子类实现约束、抽象类实例化限制。
- **Class Extension Clause**：`extends` 继承、直接父类、父子类关系、循环继承、`Object` 特殊限制。
- **Class Implementation Clause**：`implements` 接口实现、接口属性/方法实现、冲突合并、泛型接口实现。
- **Class Members**：fields、methods、accessors、constructors、method overloads、single static block。
- **Access Modifiers**：`public`、`protected`、`private` 默认与可访问性。
- **Field Declarations**：实例字段、静态字段、readonly、optional、late initialization、field override。
- **Method Declarations**：实例方法、静态方法、抽象方法、async、override、native、return `this`。
- **Class Accessors**：getter、setter、访问器成对规则、字段/方法命名冲突、override variance。
- **Constructor Declaration**：主构造、次构造、默认构造、显式 `super` / `this` 调用、初始化顺序。
- **Inheritance**：非静态可访问成员继承、静态成员不继承、构造器不继承、覆盖与实现规则。
- **Experimental**：`final class`、`final method`、`native method`、`native constructor` 等实验特性。

## 1. 类声明 Class Declarations

### 1.1 基本类声明

- 空类声明：`class C {}`。
- 带字段类：实例字段、静态字段混合。
- 带方法类：实例方法、静态方法、访问修饰符混合。
- 带访问器类：getter / setter。
- 带构造器类：无参、有参、多个 constructor。
- 带 overload 列表类：显式 class method overload。
- 带 static block 类：类体内单个 static initialization block。
- 类作为引用类型：变量类型、参数类型、返回值类型、泛型实参、数组元素、union 成员。

### 1.2 类名和声明边界

- 类名可作为 named type 使用。
- 类声明引入 class scope。
- 类体内声明成员可立即引用类名。
- 类体内字段、方法、访问器、overload 同静态状态下名称唯一。
- 同名 static 与 instance 成员是否允许分别覆盖：按“same static or non-static status”设计正负向。
- 类声明与同作用域其他类型/变量重名边界。
- 导出类、导入类、ambient declare class 作为类型使用。

### 1.3 类体成员组合

- 仅字段。
- 仅方法。
- 仅访问器。
- 字段 + 方法。
- 字段 + 访问器。
- 方法 + overload list。
- 构造器 + 字段初始化器。
- static block 位于成员前、中、后。
- static block 只能有一个。
- 构造器和 static block 不是 class member，不参与继承。

### 1.4 类声明负向

- 重复成员修饰符。
- 同静态状态字段与字段重名。
- 同静态状态字段与方法重名。
- 同静态状态访问器与字段/方法重名。
- 多个 static block。
- `Object` 显式 `extends` 其他类。
- 非法 class modifier。

## 2. 抽象类 Abstract Classes

### 2.1 抽象类正向

- `abstract class A {}` 声明。
- 抽象类包含普通字段。
- 抽象类包含普通方法。
- 抽象类包含抽象方法。
- 抽象类包含构造器。
- 抽象类继承普通类。
- 抽象类实现接口但暂不实现全部抽象成员。
- 抽象类继承抽象类并部分实现抽象方法。

### 2.2 抽象方法规则

- 抽象方法无方法体。
- 抽象方法只允许直接出现在 abstract class 中。
- 抽象方法可被非抽象子类实现。
- 抽象方法签名必须 override-compatible。
- 抽象方法不能是 `private`。
- 抽象方法不能和 `static` 同用。
- 抽象方法不能和 `final` 同用。
- 抽象方法 body 为 block 时报错。

### 2.3 抽象类负向

- `new AbstractClass()` 报错。
- 非抽象子类未实现所有继承抽象方法。
- 普通类声明 abstract method。
- abstract method 带 body。
- abstract method 声明为 private/static/final。
- 子类实现抽象方法签名不兼容。
- 子类实现抽象 accessor 签名不兼容。

## 3. 类继承 Class Extension Clause

### 3.1 extends 正向

- 类继承直接父类。
- 多层继承链：`A <- B <- C`。
- 子类继承 public/protected 非静态成员。
- 子类不继承 private 成员。
- 子类构造器通过 `super()` 调用父构造器。
- `extends` 后使用 class type reference。
- `extends` 后使用 class type alias。
- 泛型类继承泛型父类实例：`class D<T> extends B<T>`。
- 子类向父类赋值。
- 父类引用持有子类实例后的动态分派。

### 3.2 extends 负向

- `extends` 非 class type。
- `extends` type parameter。
- `extends` 不可访问 class type。
- `extends` 图存在环。
- `class Object extends X`。
- 多重类继承语法。
- 子类默认构造器无法调用父类可访问无参构造器。
- 子类 `new D(args)` 不能直接复用父类构造器。

### 3.3 父子关系语义

- 直接子类。
- 间接子类。
- 直接父类。
- 间接父类。
- `instanceof` 与继承链。
- smart cast 对父类变量窄化为子类。
- 泛型父类实例化后的字段/方法同类型规则。

## 4. 接口实现 Class Implementation Clause

### 4.1 implements 正向

- class implements 单接口。
- class implements 多接口。
- class implements 接口继承链。
- class implements 泛型接口。
- class implements 参数化接口。
- class 通过字段实现 interface property。
- class 通过 getter/setter 实现 interface property。
- class 通过方法实现 interface method。
- class 继承父类成员满足接口。
- class 继承父类 + 自身补充满足接口。
- 抽象类 implements 接口但保留抽象方法。

### 4.2 implements 类型合法性

- `implements` 后必须是 accessible interface type。
- `implements` 后不能是 class type。
- `implements` 后不能是 primitive/value type。
- `implements` 后不能是 union type。
- `implements` 后不能是 type parameter。
- 泛型类 direct superinterfaces 展开后类型正确。

### 4.3 接口成员冲突

- 两个接口同名 property 类型相同，class 字段实现通过。
- 两个接口同名 property 类型不同，class 字段实现失败。
- class 字段类型必须与所有继承 property 类型完全相同，不能只用子类型。
- class 同时继承父类字段和接口 property。
- class field 与接口 method 同名冲突。
- class method 与接口 property 同名冲突。
- 多接口 default method 冲突。
- 当前 class 方法优先实现接口方法。

### 4.4 required / optional property 实现

- required property 必须实现。
- optional property 可省略。
- optional property 通过 `T | undefined` 实现。
- required property 不能由 optional field 降级实现。
- readonly interface property 与 class field/accessor 的兼容性。
- getter-only / setter-only property 实现边界。

## 5. Class Members 总规则

### 5.1 成员类别

- Field。
- Method。
- Accessor。
- Constructor。
- Explicit method overload。
- Static initialization block。

### 5.2 static / instance 划分

- static field 不属于实例。
- static method 不属于实例。
- static accessor 不属于实例。
- instance field 每个实例独立。
- instance method 通过对象引用调用。
- static 成员通过类名限定访问。
- instance 成员通过实例访问。
- static 成员不能通过实例访问。
- instance 成员不能通过类名访问。

### 5.3 成员继承

- public/protected instance 成员被继承。
- private 成员不被子类访问。
- private 成员名可在子类重新声明。
- static 成员不继承。
- constructor 不继承。
- static block 不继承。
- direct superclass 成员优先级。
- direct superinterface 成员参与 class members。

### 5.4 名称唯一性

- 同 static 状态字段与字段同名失败。
- 同 static 状态字段与方法同名失败。
- 同 static 状态字段与访问器同名失败。
- 同 static 状态方法与访问器同名失败。
- overload name 与字段/方法冲突边界。
- static 和 instance 同名是否允许按规范“same static or non-static status”设计验证。

## 6. 访问修饰符 Access Modifiers

### 6.1 public

- 未显式修饰默认为 public。
- public field 外部可访问。
- public method 外部可调用。
- public accessor 外部可读写。
- public constructor 外部可 `new`。
- public 成员所在类型也必须 accessible。

### 6.2 private

- private field 仅声明类内部访问。
- private method 仅声明类内部调用。
- private accessor 仅声明类内部访问。
- private constructor 阻止外部实例化。
- 子类不能访问父类 private 成员。
- 子类可声明同名成员，因为父 private 成员不可访问。
- 外部函数不能访问 private 成员。
- private constructor 作为唯一构造器时无法实例化。

### 6.3 protected

- protected field 声明类内部可访问。
- protected field 派生类内部可访问。
- protected method 派生类内部可调用。
- protected accessor 派生类内部可访问。
- 外部函数不能通过实例访问 protected。
- protected constructor 只允许派生类构造调用。
- 非派生类不能访问 protected。

### 6.4 修饰符重复和组合

- 同一 access modifier 重复报错。
- public/private/protected 多个同时出现报错。
- static + public/protected/private 合法。
- readonly + public/protected/private 合法。
- abstract/private 方法组合报错。
- static/abstract 方法组合报错。
- static/override 字段或方法组合报错。

## 7. 字段 Field Declarations

### 7.1 字段基本声明

- 显式类型字段。
- 类型推断字段。
- 字段带 initializer。
- 字段无 initializer 但构造器初始化。
- 字段使用默认值初始化。
- 字段类型为 class/interface/enum/array/tuple/function/union/utility。
- 字段 initializer assignment 兼容性。

### 7.2 字段语法和名称负向

- modifier 重复。
- 同名字段重复。
- 字段和同静态状态方法同名。
- 字段和同静态状态 accessor 同名。
- 字段 initializer 类型不兼容。
- 非 optional 字段未初始化且无默认值/构造器初始化。

### 7.3 static field

- static field 通过类名访问。
- static field 所有实例共享。
- static field 可 readonly。
- static field 可 private/protected/public。
- static field 不能使用外围类型参数作为类型。
- static field 可由 static block 初始化。
- static field 不能通过实例访问。
- 子类不能隐式访问父 static field。
- 子类声明同名 static field 是自身成员。

### 7.4 instance field

- instance field 通过对象引用访问。
- 每个实例独立持有字段。
- instance field 可访问控制。
- instance field 可在构造器中赋值。
- instance field initializer 每次实例创建执行。
- instance field 不能通过类名访问。

### 7.5 readonly field

- readonly instance field initializer 初始化。
- readonly instance field constructor 初始化。
- readonly static field initializer 初始化。
- readonly static field static block 初始化。
- 初始化后重新赋值报错。
- readonly field 在方法中修改报错。
- readonly field 外部修改报错。
- overriding field readonly 规则：父非 readonly，子 readonly 报错。

### 7.6 optional field

- `f?: T` 等价 `T | undefined`。
- optional field 无 initializer 默认 `undefined`。
- optional field 显式 initializer。
- optional field 与 `T | undefined` 字段行为对比。
- optional field 被对象字面量省略。
- optional field 读取需处理 undefined。
- optional field 不能与 late initialization 同用。

### 7.7 field initialization

- 字段默认值初始化。
- 字段 initializer 初始化。
- 构造器初始化 instance field。
- static block 初始化 static field。
- initializer 表达式只执行一次。
- instance initializer 每次 `new` 执行。
- `this` 出现在 field initializer 产生 warning。
- `super` 出现在 field initializer 产生 warning。
- field initializer 调用 `this.method()` 的 warning/runtime 风险。
- lambda 捕获 `this` 出现在 field initializer 的 warning/runtime 风险。
- 初始化顺序：构造实参求值、父字段、父构造器、子字段、子构造器。

### 7.8 late initialization field

- `f!: T` 声明正向。
- late init field 表现为 `T` 访问类型。
- late init field 实际含 `undefined` 检查。
- late init field 必须是 instance field。
- late init field 不能是 nullish type。
- late init field 不能有 initializer。
- late init field 不能 readonly。
- late init field 不能 optional。
- late init field 读取前显式初始化通过。
- 编译期可识别未初始化读取时报错。
- 编译期不可识别时运行期检查。

### 7.9 override field

- 子类 same-name same-type instance field 可 override 父字段。
- `override` 关键字不是必须。
- 使用 `override` 且无父字段时报错。
- `static override` field 报错。
- override field 类型必须完全相同。
- override field access modifier 必须相同。
- override field 必须显式初始化。
- override field 可在构造器初始化。
- override field 不能只依赖默认值。
- 父字段 initializer 仍会执行。
- 子字段 initializer 覆盖最终可见值。
- 多层 override 初始化顺序。
- 泛型父类实例化后 same-type 规则。
- 父非 readonly，子 readonly 报错。
- field override getter/setter 报错。
- getter/setter override field 报错。
- 详见专项：[Override_Fields_Test_Mindmap.md](./ets_cases/OverrideFields/Override_Fields_Test_Mindmap.md)。

## 8. 方法 Method Declarations

### 8.1 实例方法

- public instance method。
- private instance method。
- protected instance method。
- 方法参数类型。
- 方法返回类型。
- 方法类型参数。
- 方法体访问 `this`。
- 方法体访问 private/protected/public 成员。
- 方法调用参数兼容性。
- 方法作为 overload implementation 候选。

### 8.2 static method

- static method 通过类名调用。
- static method 不属于实例。
- static method 不能通过实例调用。
- static method 不继承。
- static method 可访问同类 private/protected static 成员。
- static method 可访问同类 private/protected instance 成员需要实例引用。
- static method 不能使用外围 class type parameter。
- static method 不能是 abstract。
- static method 与 override 同用报错。
- 子类同名 static method 是自身静态成员，不是 override。
- 详见专项：[Static_Member_Inheritance_Test_Mindmap.md](./ets_cases/StaticMemberInheritance/Static_Member_Inheritance_Test_Mindmap.md)。

### 8.3 abstract method

- abstract method 无 body。
- abstract method 只能在 abstract class 直接声明。
- abstract method 不能 private。
- abstract method 不能 static。
- abstract method 不能 final。
- 非抽象子类必须实现。
- 实现签名必须 override-compatible。

### 8.4 async method

- async instance method。
- async static method。
- async method 返回 `Promise<T>`。
- async method 与 override。
- async method 与 access modifier。
- async method 交叉规则参考 concurrency async methods。

### 8.5 override method

- override method 必须覆盖父类或接口可覆盖方法。
- override 无目标时报错。
- static + override 报错。
- override 签名必须 override-compatible。
- 参数类型逆变/兼容边界。
- 返回类型协变/兼容边界。
- access modifier 不能降低可见性。
- override abstract method。
- override concrete method。
- override accessor 规则在 accessor 章节覆盖。
- overload + override：编译期选签名，运行期动态分派。

### 8.6 native method

- native method 为 experimental。
- native method 无 method body。
- native method 带 body 报错。
- 非 native 非 abstract method 无 body 报错。
- native method 与 static/instance。
- native method 与 access modifier。
- native method 与 override。

### 8.7 method body

- abstract/native method body 不能是 block。
- 普通方法必须有 body。
- 返回非 void 的方法所有路径必须 return。
- void 方法可无 return。
- return 表达式类型必须兼容返回类型。
- 方法体内 `this` 类型。
- 方法体内 `super` 调用。

### 8.8 methods returning `this`

- instance method 返回类型可写 `this`。
- 只能 `return this`。
- 可返回另一个返回 `this` 的方法调用结果。
- 返回新对象时报错。
- 返回父类/子类对象时报错。
- override 时子类方法返回类型也必须是 `this`。
- `new C().foo()` 类型为 `C`。
- `new D().foo()` 类型为 `D`。

### 8.9 explicit class method overload

- class 内显式 overload list。
- overload list 顺序影响解析。
- overload list 中目标方法存在性。
- overload list 与同名字段冲突。
- overload list 与 static/instance 状态匹配。
- overload list 中签名等价冲突。
- overload list 实现方法访问性。
- overload 与继承方法集合。
- overload 与 interface 方法实现。

## 9. Class Accessor Declarations

### 9.1 getter

- getter 有显式返回类型。
- getter 无返回类型但可推断。
- getter 无参数。
- getter 通过字段访问语法读取。
- getter 不能按方法调用。
- getter return type 推断失败时报错。

### 9.2 setter

- setter 单个参数。
- setter 无返回类型。
- setter 通过字段赋值语法调用。
- setter 不能按方法调用。
- setter 参数不能 optional。
- setter 带返回类型报错。
- setter 多参数报错。

### 9.3 getter + setter 成对

- 同名 getter/setter 同时存在。
- getter/setter modifiers 必须一致。
- getter/setter 类型兼容。
- public getter + private setter 是否按规范报错。
- protected getter + protected setter。
- static getter + static setter。
- instance getter + instance setter。

### 9.4 访问器命名冲突

- accessor 与同名 field 冲突。
- accessor 与同名 method 冲突。
- static accessor 与 static field 冲突。
- instance accessor 与 instance field 冲突。
- static accessor 与 instance field 同名边界。
- accessor 与 inherited field/method/accessor 冲突。

### 9.5 accessor override

- accessor 作为 method 参与 override。
- getter 返回类型协变。
- setter 参数类型逆变。
- override getter。
- override setter。
- override getter + setter。
- accessor override field 报错。
- field override accessor 报错。
- accessor access modifier 兼容性。

## 10. 构造器 Constructor Declaration

### 10.1 constructor 声明

- 无参 constructor。
- 有参 constructor。
- constructor 参数规则同 method。
- constructor 无返回类型。
- constructor 有 optional identifier 的场景。
- constructor access modifier：public/private/protected。
- constructor 被 `new` 调用。
- constructor 被显式 `super` 调用。
- constructor 被显式 `this` 调用。
- native constructor experimental。

### 10.2 constructor 负向

- constructor 声明返回类型。
- 非 native constructor 无 body。
- native constructor 有 body。
- constructor 使用非法 modifier。
- constructor 重复 modifier。
- private constructor 外部 `new`。
- protected constructor 非派生外部 `new`。
- 唯一构造器不可访问导致不能创建实例。

### 10.3 默认构造器

- 无 constructor 时隐式 public 无参默认构造器。
- 默认构造器执行字段 initializer。
- 派生类默认构造器隐式调用父无参构造器。
- 父类无可访问无参构造器时报错。
- 父类 private 无参构造器时报错。
- `Object` 默认构造器 body 为空。

### 10.4 主构造器 body 顺序

- step 1：`super` 前可执行不使用 `this/super` 的任意代码。
- step 2：派生类显式 `super(...)`。
- step 3：编译器插入字段 initializer。
- step 4：字段未初始化前不得读取。
- step 5：所有字段初始化后可任意访问。
- 构造实参求值早于构造器 body。
- 父类字段初始化早于父构造器 body。
- 子类字段初始化晚于 `super()`。
- 子类构造器 body 后续代码最后执行。

### 10.5 super constructor call

- 派生类 constructor 可显式 `super()`。
- 父无参 constructor 可隐式插入 `super()`。
- 父 required 参数 constructor 无法隐式插入。
- 父 optional 参数 constructor 可隐式插入。
- `super()` 必须是 constructor root-level statement。
- `super()` 参数不能引用 `this`。
- `super()` 参数不能引用 `super`。
- `super()` 参数不能引用实例字段。
- `super()` 参数不能调用实例方法。
- `super()` 指向不可访问父构造器时报错。
- `super()` 不能作为表达式使用。

### 10.6 secondary constructor / this constructor call

- 同类 constructor 可通过 `this(...)` 调用另一个 constructor。
- `this(...)` 必须是 root-level statement。
- `this(...)` 参数不能引用 `this/super`。
- `this(...)` 参数不能引用实例字段/方法。
- secondary constructor 可在 `this(...)` 前执行不使用 this/super 的代码。
- secondary constructor 可在 `this(...)` 后执行任意代码。
- constructor 直接调用自身报错。
- constructor 间接循环调用报错。
- constructor body 最多一个 `this(...)` 或 `super(...)` 调用。

### 10.7 constructor return

- constructor 可 `return;`。
- constructor 不能 `return expr`。
- constructor body 类似 method body 但有初始化语义。

### 10.8 构造器与继承

- 父构造器不被子类继承。
- 子类 `new D(parentArgs)` 不会使用父类 constructor。
- 子类必须声明自身 constructor 才能接收对应参数。
- 子类 constructor 通过 `super` 显式适配父构造参数。

## 11. Static Initialization

### 11.1 static block 正向

- 单个 static block。
- static block 初始化 static field。
- static block 可访问 static private field。
- static block 可调用 static private method。
- static block 与 static field initializer 顺序。
- static block 在类初始化时执行。
- static block 与继承链初始化顺序。

### 11.2 static block 负向

- 多个 static block。
- static block 使用实例字段。
- static block 使用实例方法。
- static block 使用 `this`。
- static block 使用 `super` 边界。
- static block 中非法 return。

## 12. 继承 Inheritance

### 12.1 继承成员集合

- 从 direct superclass 继承 public/protected instance field。
- 从 direct superclass 继承 public/protected instance method。
- 从 direct superclass 继承 public/protected instance accessor。
- 从 direct superinterface 获取方法/属性约束。
- private 成员不对派生类 accessible。
- static 成员不继承。
- constructor 不继承。
- static block 不继承。

### 12.2 override 与 implement

- 非抽象 class 必须实现所有继承 abstract methods。
- 方法实现签名 override-compatible。
- accessor 实现签名 override-compatible。
- field override 规则单独覆盖。
- interface property 由 field 实现。
- interface property 由 accessor 实现。
- interface method 由 class method 实现。

### 12.3 成员解析优先级

- 当前类声明成员优先。
- 直接父类成员。
- 直接接口成员。
- 多接口 extends 顺序对 overload / 默认实现的影响。
- 父类成员与接口成员冲突。
- 当前类 override 去重父接口方法。

### 12.4 动态分派

- 父类引用调用 overridden instance method 分派到子类。
- `super.method()` 不发生动态分派。
- static method 不动态分派。
- field 访问不按 method override 分派。
- accessor 调用按 getter/setter override 规则。

## 13. 泛型类与 class 规则

### 13.1 泛型类声明

- `class C<T>`。
- 多类型参数。
- 类型参数约束。
- 类型参数默认约束。
- 泛型字段。
- 泛型方法。
- 泛型构造器参数。
- 泛型父类实例化。
- 泛型接口实现。

### 13.2 泛型类负向

- static field 使用 class type parameter 报错。
- static method header/body 使用 class type parameter 报错。
- static accessor 使用 class type parameter 报错。
- 泛型 override field same-type 不匹配。
- 泛型 override method 签名不兼容。
- `new T()` type parameter 作为 constructor typeReference 报错。

### 13.3 泛型擦除相关

- 泛型类 `instanceof` 擦除边界。
- 泛型字段 override 使用实例化后类型比较。
- overload equivalent signatures 中泛型擦除影响。
- class implements 参数化接口 direct superinterfaces 展开。

## 14. 对象字面量与 class

### 14.1 object literal of class type

- 对象字面量初始化 class type。
- class 有默认构造器。
- class 有显式无参构造器。
- class constructor 全 optional 参数。
- object literal 字段必须对应 class field。
- object literal 字段类型必须 assignable。
- object literal 可设置 setter property。
- object literal 不能设置 private/protected 字段。

### 14.2 object literal class 负向

- class 无可访问无参或全 optional 构造器。
- object literal 新增不存在字段。
- object literal 缺失 required field。
- object literal 字段类型不兼容。
- object literal 显式设置 constructor 初始化字段冲突。
- object literal 访问 private/protected field。

### 14.3 object literal 与 interface 实现类差异

- object literal of interface 创建匿名 class。
- object literal method 中 `this` 指向对象字面量类型。
- interface default method 可省略实现。
- class type object literal 必须满足 class 字段/构造器规则。

## 15. final / native / experimental

### 15.1 final class

- final class 声明。
- final class 可实例化。
- final class 不能被继承。
- final class 与 abstract 组合边界。
- final class 与 export/import。

### 15.2 final method

- final method 声明。
- final method 可调用。
- final method 不能被 override。
- final method 与 abstract 组合报错。
- final method 与 static/instance。

### 15.3 native method

- native method 无 body。
- native method 有 body 报错。
- native method 与 access modifier。
- native method 与 static。
- native method 与 override。

### 15.4 native constructor

- native constructor 无 body。
- native constructor 有 body 报错。
- native constructor 与 access modifier。
- native constructor 调用边界。

## 16. 编译失败测试矩阵

### 16.1 声明/命名失败

- 重复 class member modifier。
- 同名字段重复。
- 同名方法/字段冲突。
- accessor 与字段/方法冲突。
- 多个 static block。

### 16.2 访问失败

- 外部访问 private field/method/accessor。
- 子类访问父 private 成员。
- 外部访问 protected field/method/accessor。
- 外部调用 private/protected constructor。
- `super()` 调用不可访问父 constructor。

### 16.3 初始化失败

- 非 optional/late 字段未初始化。
- override field 未显式初始化。
- late init field 读取前未初始化。
- static field 未在 initializer/static block 初始化且无默认值场景。
- 构造器中初始化顺序违规。

### 16.4 继承/实现失败

- extends 非 class。
- implements 非 interface。
- 继承循环。
- 非抽象子类未实现抽象方法。
- interface required property 未实现。
- interface property 类型不完全一致。
- 父类无可访问无参 constructor 且子类默认 constructor。

### 16.5 override 失败

- override 无目标。
- static override。
- method override 签名不兼容。
- field override 类型不同。
- field override access modifier 不同。
- field/accessor 互相 override。
- final method 被 override。

### 16.6 constructor 失败

- 非 native constructor 无 body。
- native constructor 有 body。
- constructor 返回值。
- constructor 显式 `return expr`。
- `super/this` 调用非 root-level。
- `super/this` 参数引用实例成员。
- 多个 `super/this` 调用。
- constructor 自调用或间接循环。

### 16.7 static 失败

- 子类通过自身类名访问父 static 成员。
- 实例访问 static 成员。
- 类名访问 instance 成员。
- static method 使用 class type parameter。
- static field 使用 class type parameter。
- static block 使用 instance 成员。

## 17. 运行时测试矩阵

- 字段初始化顺序：父字段、父构造、子字段、子构造。
- 构造实参求值顺序。
- overridden field 父 initializer 与子 initializer 都执行。
- 父类引用调用 override method 的动态分派。
- `super.method()` 调用父实现。
- static field 多实例共享。
- instance field 多实例隔离。
- getter/setter 调用顺序。
- object literal class 构造器执行顺序。
- late init 未初始化读取 runtime error。
- `this` in field initializer warning 场景的 runtime 风险。

## 18. 与已有专项设计的衔接

- 静态成员继承链专项：`Classes/ets_cases/StaticMemberInheritance/Static_Member_Inheritance_Test_Mindmap.md`。
- override field 专项：`Classes/ets_cases/OverrideFields/Override_Fields_Test_Mindmap.md`。
- field override 与 interface property 已知问题记录：`Classes/ets_cases/Field_Override_Interface_Property_Issue_Report.md`。
- class 与 overload 交叉场景：`SEMANTICS/ets_cases/Overloading/Overloading_Test_Mindmap.md`。
- class 与 union normalization 交叉场景：`Types/ets_cases/UnionNormalization/Union_Normalization_Class_Interface_Test_Design.md`。

## 19. 覆盖优先级

### P0

- 类声明。
- access modifiers。
- fields：static/instance/readonly/optional/late init。
- constructors：default/primary/super/this/初始化顺序。
- inheritance。
- abstract class/method。
- method/accessor override。
- interface implementation。
- static members not inherited。

### P1

- explicit class method overload。
- object literal of class/interface。
- generic class。
- field override 初始化顺序。
- methods returning `this`。
- accessor variance。
- private/protected constructor。
- static initialization block。

### P2

- final/native experimental。
- 深层继承。
- 多接口冲突复杂组合。
- smart cast 与 class 成员访问。
- 泛型擦除与 class overload 等价签名。
- warning 场景和 runtime 风险。

## 20. 用例落位建议

- 总目录：`Classes/ets_cases`。
- 静态成员继承链正向编译：`Classes/ets_cases/StaticMemberInheritance/compile-pass`。
- 静态成员继承链负向编译：`Classes/ets_cases/StaticMemberInheritance/compile-fail`。
- 静态成员继承链运行时行为：`Classes/ets_cases/StaticMemberInheritance/runtime`。
- 字段覆盖专项：`Classes/ets_cases/OverrideFields`。
- 静态成员专项：沿用 `STATIC_PASS/FAIL/RT_*` 命名。
- 新增全量 class 用例建议命名：`CLASS_PASS_*`、`CLASS_FAIL_*`、`CLASS_RT_*`。

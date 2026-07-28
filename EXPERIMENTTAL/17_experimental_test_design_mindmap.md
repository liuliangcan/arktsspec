# ArkTS 实验特性全量测试设计脑图

> 基于 `17_experimental.rst` 规范文档，覆盖全部实验特性章节

---

## 1. Type `char`
### 1.1 char 类型基础
- char 是 16-bit Unicode code unit (U+0000 ~ U+FFFF)
- char 是 class type，是 Object 的子类型
- char 可用于任何期望 class name 的位置

### 1.2 char 字面量 (char Literals)
- 基本字面量语法 `c'x'`
- 转义序列字面量 `c'\n'`
- 十六进制转义 `c'\x7F'`
- Unicode 转义 `c'\u0000'`
- 超范围错误：`c'\u{FFFFF}'` 应报编译时错误
- 字面量类型为 char

### 1.3 char 操作 (char Operations)
- char 与 char 的相等运算 `==` / `===`
- char 与 char 的关系运算 `<` / `>` / `<=` / `>=`
- char 与数值类型 (number/int) 的相等运算
- char 与数值类型的关系运算
- char 与 char 使用 `new char` 构造
- char 与不兼容类型运算 → 编译时错误

---

## 2. Fixed-Size Array Types (`FixedArray<T>`)
### 2.1 基本特性
- 固定长度，创建后不可改变
- 通过 `length` 属性获取长度
- 通过索引访问元素（常量时间操作）
- 元素类型必须可赋值给声明类型
- 非可调整大小数组与可调整大小数组不兼容

### 2.2 数组字面量创建
- `let a: FixedArray<number> = [1, 2, 3]`
- 元素读写 `a[1] = 7` / `let y = a[2]`
- 越界访问 `a[3]` → 运行时错误

### 2.3 构造函数创建
- `constructor(len: int, elem: T)` 创建指定长度并填充
- `new FixedArray<string>(3, "a")` → `["a", "a", "a"]`

### 2.4 类型擦除限制
- `T` 必须是类型擦除保留的类型
- 联合类型 `FixedArray<string | number>` → 编译时错误
- 泛型函数返回 `FixedArray<T | number>` → 编译时错误

### 2.5 与 Resizable Array 不兼容
- `a = b` (FixedArray ← Array) → 编译时错误
- `b = a` (Array ← FixedArray) → 编译时错误

---

## 3. Value Array Types (`ValueArray<T>`)
### 3.1 基本特性
- 内置类型，元素必须是值类型 (value type)
- 固定长度，创建后不可改变
- 通过 `length` 属性获取长度
- 通过索引访问元素（常量时间操作）
- 连续内存，存储原始值而非引用
- 不是泛型类型（尽管使用泛型语法）
- 无子类型关系（除类型参数完全相同外）

### 3.2 数组字面量创建
- `let a: ValueArray<int> = [1, 2, 3]`
- 元素读写、越界访问测试

### 3.3 构造函数创建
- `constructor(len: int, elem: T)`
- `new ValueArray<double>(3, 7.)` → `[7., 7., 7.]`

### 3.4 类型约束错误
- `ValueArray<string>` → 编译时错误（string 非值类型）
- `ValueArray<int | undefined>` → 编译时错误（undefined 非值类型）

---

## 4. Resizable Array Creation Expressions
### 4.1 基本语法
- `new type[dimension](element)` 语法
- 维度表达式类型必须可赋值给 `int`
- 元素类型必须可赋值给 `arrayElementType`

### 4.2 创建方式
- 指定大小和初始值：`new number[3](7)` → `[7, 7, 7]`
- 类类型数组：`new A[array_size](new A(1))`
- 联合类型数组：`new (Object|undefined)[5](undefined)`
- 函数类型数组：`new Functor[5](() => void => {})`
- 数组的数组：`new Arr[5]([3.14])`
- 括号包裹类型：`new (SomeType)[n](val)`

### 4.3 编译时错误
- 负数维度（常量）：`new number[-3](0)` → 编译时错误
- 浮点维度：`new number[3.14](0)` → 编译时错误
- 类型参数作为元素类型：`new T[2](element)` → 编译时错误

### 4.4 运行时错误
- 负数维度（变量）：运行时抛出 `NegativeArraySizeError`
- 内存不足：运行时抛出 `OutOfMemoryError`
- 维度表达式异常完成 → 数组创建表达式异常完成

### 4.5 运行时求值顺序
- 先求值维度表达式
- 检查维度值 ≥ 0
- 分配空间
- 初始化元素

---

## 5. Indexable Types
### 5.1 基本概念
- 声明 `$_get(index: Type1): Type2` 支持读取
- 声明 `$_set(index: Type1, value: Type2)` 支持写入
- 同时声明两者支持完整索引操作

### 5.2 只读/只写
- 仅有 `$_get`：可读不可写 → 写入时编译时错误
- 仅有 `$_set`：可写不可读 → 读取时编译时错误
- 两者皆有：读写均支持

### 5.3 索引类型
- number 索引：`$_get(index: number): Type`
- string 索引：`$_get(index: string): Type`

### 5.4 特殊规则
- `$_get`/`$_set` 是普通函数，可显式调用
- 可声明为 abstract
- 可在 interface 中声明并延迟实现
- 可被 override，支持动态派发
- 可在泛型类/接口中使用
- 标记为 `async` → 编译时错误

### 5.5 接口继承
- `Indexable<K,V>` extends `ReadonlyIndexable<K,V>`
- 泛型实现：`IndexableByNumber<V>` / `IndexableByString<V>`

---

## 6. Iterable Types
### 6.1 基本概念
- 实现 `Iterable` 接口
- 必须有 `$_iterator()` 方法，返回类型为 `Iterator` 的子类型
- 联合可迭代类型也是可迭代的
- Array 和 string 类型天然可迭代

### 6.2 实现可迭代类型
- 自定义类实现 `Iterable<T>`
- 自定义 Iterator 类实现 `Iterator<T>`
- `next()` 返回 `IteratorResult<T>`
- `for-of` 遍历测试

### 6.3 `$_iterator` 方法规则
- 是普通方法，可显式调用
- 可声明为 abstract
- 可在接口中定义
- 标记为 `async` → 编译时错误

### 6.4 兼容性
- `[Symbol.iterator]` 写法（已弃用，未来可能移除）
- TS 兼容代码支持

---

## 7. Callable Types
### 7.1 `$_invoke` 方法
- 静态方法，任意签名
- 隐式调用：`C()` 等同于 `C.$_invoke()`
- 多个重载 `$_invoke` 不同签名
- 实例方法 `$_invoke` 不使类可调用

### 7.2 `$_instantiate` 方法
- 静态方法，第一个参数为 factory `() => ClassType`
- 隐式调用时 factory 自动传递
- 可有额外参数：`C("world")` 调用对应重载
- 显式调用需手动传递 factory
- 多个 `$_instantiate` 不同签名
- 同参数集不同返回类型 → 编译时错误
- 实例方法 `$_instantiate` 不使类可调用

### 7.3 互斥规则
- 同一类不能同时定义 `$_invoke` 和 `$_instantiate` → 编译时错误
- `new C()` 只调用构造函数，不调用 `$_invoke`/`$_instantiate`

### 7.4 编译时错误
- `T` 既无 `$_invoke` 也无 `$_instantiate` 时调用 `T()` → 编译时错误
- `$_instantiate` 第一个参数不是 factory → 编译时错误
- 无无参构造函数时隐式 factory → 编译时错误
- 可选 factory 参数使用默认实现 → OK

### 7.5 泛型限制
- 静态方法无法访问泛型类型参数
- `$_instantiate` 不能为泛型类型声明
- `$_invoke` 可声明但类型调用不能使用类型参数

### 7.6 继承链与 override
- 父类 static `$_invoke` / `$_instantiate` 不被子类继承
- 子类未直接声明 callable 方法时，子类 type call 与显式 special method call 均失败
- 子类直接声明同名 special static 方法属于新声明，不是 override
- 子类 callable 候选签名不得回退到父类
- `static override $_invoke` / `static override $_instantiate` → 编译时错误
- 父类和子类可分别采用不同 callable 机制，不触发同一类互斥规则
- 多级继承同样执行 static member inheritance cutoff

---

## 8. For-of Explicit Type Annotation
### 8.1 显式类型注解
- `for (let str: string of x)` 语法
- 元素类型必须可赋值给变量类型
- 类型不匹配 → 编译时错误

---

## 9. Explicit Overload Declarations
### 9.1 函数显式重载 (Explicit Function Overload)
#### 9.1.1 基本语法
- `overload name { func1, func2 }` 语法
- 按列表顺序查找匹配签名
- 无匹配签名 → 编译时错误
- 被重载函数仍可独立显式调用

#### 9.1.2 编译时错误
- 标识符引用不可访问函数
- 标识符引用隐式重载函数名
- 标识符引用非函数实体
- 不同模块/命名空间作用域的函数 → 编译时错误
- 导出重载但未导出被重载函数 → 编译时错误
- 标识符与同名变量冲突 → 编译时错误
- 与同名隐式重载函数集冲突 → 编译时错误
- 以接收器方法语法调用 → 编译时错误

#### 9.1.3 名称复用
- 重载名与被重载函数同名（该函数在列表中）→ OK
- 函数引用 `let f = foo` 指向函数而非重载
- 非列表中的同名函数 → 编译时错误

#### 9.1.4 泛型重载
- 显式类型参数调用：仅考虑兼容类型参数数量的实体
- 隐式类型参数调用：考虑所有实体

#### 9.1.5 多重声明
- 同一实体可出现在多个显式重载声明中

### 9.2 类方法显式重载 (Explicit Class Method Overload)
#### 9.2.1 基本语法
- `overload name { method1, method2 }`
- 支持 `static` 和 `async` 修饰符

#### 9.2.2 编译时错误
- 修饰符多次使用
- 标识符引用不可访问方法（声明或继承的）
- 标识符引用隐式重载方法名
- static 与 non-static 不匹配
- async 标记不匹配
- public 重载包含非 public 方法
- protected 重载包含 private 方法

#### 9.2.3 访问修饰符
- 重载与被重载方法可不同访问修饰符
- 特定组合规则

#### 9.2.4 继承与重写
- 子类继承父类显式重载
- 子类重写显式重载必须列出父类所有方法
- 子类可添加新方法并改变顺序
- 基于对象引用类型在编译时替换

#### 9.2.5 特殊方法重载
- `$_get` 方法重载（按索引类型分派）
- `$_set` 方法重载

#### 9.2.6 接口实现
- 实现多个同名显式重载的接口
- 必须定义新显式重载包含所有方法
- 遗漏方法 → 编译时错误

### 9.3 接口方法显式重载 (Explicit Interface Method Overload)
#### 9.3.1 基本语法
- `overload name { method1, method2 }`
- 编译时按对象引用类型替换

#### 9.3.2 编译时错误
- 标识符引用不可访问方法/非方法/隐式重载名

#### 9.3.3 类实现
- 必须包含接口中所有被重载方法
- 未重写则继承接口重载
- 可改变方法顺序

#### 9.3.4 接口继承
- 子接口重写父接口显式重载
- 必须包含所有父接口方法
- 继承多个同名显式重载时必须重写

### 9.4 重载名与方法名相同
#### 9.4.1 合法场景
- 超类方法作为重载列表项
- 方法可被正常重写
- 接口与实现类之间

#### 9.4.2 编译时错误
- 同名方法不在重载列表中
- 方法引用 `let f = obj.foo` 指向方法而非重载

---

## 10. Native Functions and Methods
### 10.1 Native 函数
- `native` 关键字标记
- 有函数体 → 编译时错误
- 无函数体（分号/空体）→ OK

### 10.2 Native 方法
- `native` 关键字标记
- `abstract` + `native` 同时使用 → 编译时错误
- 有方法体（block）→ 编译时错误
- 分号/空体 → OK

### 10.3 Native 构造函数
- `native` 关键字标记
- 有非空构造函数体 → 编译时错误

### 10.4 Native Accessor
- `native` 修饰符标记 getter/setter
- 有函数体 → 编译时错误
- 无函数体 → OK

---

## 11. Final Classes
### 11.1 基本特性
- `final` 修饰的类不可被继承
- final 类的方法不可被重写
- final 类表达式只能有该类对象作为值

### 11.2 编译时错误
- extends 子句包含 final 类 → 编译时错误

---

## 12. Final Methods
### 12.1 基本特性
- `final` 修饰的方法不可在子类中重写

### 12.2 编译时错误
- `abstract` + `final` 同时使用 → 编译时错误
- `static` + `final` 同时使用 → 编译时错误
- final 方法被重写 → 编译时错误

---

## 13. Sealed Classes (草案)
### 13.1 基本特性
- `sealed` 修饰的类仅在当前模块/命名空间内可继承
- 模块外部等同于 final

### 13.2 编译时错误
- 当前模块/命名空间外 extends sealed 类 → 编译时错误

---

## 14. Default Interface Method Declarations
### 14.1 基本语法
- 接口中带 block 的方法声明
- 可声明为 `private`
- 提供默认实现

### 14.2 类实现
- 实现类未重写 → 使用默认实现
- 实现类重写 → 使用重写版本

---

## 15. Functions with Receiver
### 15.1 基本语法
- 顶层声明，第一个参数用 `this` 关键字命名
- `function name(this: Type, ...params) { ... }`

### 15.2 调用方式
- 普通函数调用：`foo(receiver, args...)`
- 方法调用语法：`receiver.foo(args...)`

### 15.3 `this` 关键字规则
- `this` 仅用于第一个参数 → 否则编译时错误
- 函数体内 `this` 对应第一个参数
- 第一个参数 `this` 是只读的

### 15.4 访问控制
- 仅能访问 public 成员
- 访问 private/protected 成员 → 编译时错误

### 15.5 派生类/接口作为接收者
- 派生类对象可作为接收者调用
- 接口类型作为接收者
- 派生类实例作为接收者

### 15.6 静态派发
- 基于声明的接收者类型静态派发
- 非动态派发（非虚方法行为）
- `Base` 类型引用指向 `Derived` 对象 → 仍调用 Base 版本

### 15.7 名称冲突
- 实例方法优先于接收者函数
- 接收者函数仍可显式调用

### 15.8 泛型接收者函数
- 泛型接收者函数声明
- 隐式/显式泛型实例化

### 15.9 模块与命名空间
- 可定义在其他模块中
- 命名空间内定义：外部只能函数调用，不能方法调用语法

### 15.10 与显式重载交互
- 可出现在显式重载列表中
- 但不能用方法访问语法调用

---

## 16. Function Types with Receiver
### 16.1 基本语法
- `(this: A) => boolean`
- 第一个参数为 receiver parameter

### 16.2 泛型
- `type FB<T> = (this: B<T>, x: T): void`

### 16.3 类型兼容性
- 与普通函数类型双向兼容（参数名忽略）
- `(this: A) => boolean` ≈ `(a: A) => boolean`
- 函数赋值双向 OK

### 16.4 方法调用语法限制
- 仅函数类型 with receiver 可用于方法调用语法
- 普通函数类型用方法调用 → 编译时错误

### 16.5 参数类型
- 作为函数参数传递
- 方法调用语法 `p.f()` 与普通调用 `f(p)` 等价

### 16.6 编译时错误
- 赋值时使用方法调用语法 → 编译时错误

---

## 17. Lambda Expressions with Receiver
### 17.1 基本语法
- `(this: A): void => { ... }`
- lambda 体内 `this` 对应第一个参数

### 17.2 调用方式
- 方法调用语法：`a.f()`
- 普通调用语法：`f(a)`

### 17.3 在类/接口中声明
- lambda 体内 `this` 指向 lambda 参数，非外围类
- 类字段 lambda 需显式传递参数
- 接口中的函数类型属性

### 17.4 作为参数传递
- 传递给期望函数类型 with receiver 的参数

---

## 18. Trailing Lambdas
### 18.1 基本语法
- 最后一个参数为函数类型时，lambda 可写在调用之后
- `foo() { ... }` 等同于 `foo(() => { ... })`

### 18.2 async trailing lambda
- `async` 修饰符标记异步 lambda

### 18.3 编译时错误
- 最后一个参数不是函数类型 → 编译时错误
- trailing lambda 不支持带参数（除 receiver 参数）
- 非可选参数函数无参调用 → 编译时错误

### 18.4 分号分隔
- `foo(); { ... }` → 分号阻止 trailing lambda
- 最后参数为可选时使用默认值

### 18.5 可选参数跳过
- 跳过前面的可选参数，仅传 trailing lambda
- 跳过的参数值为 `undefined`

---

## 19. Accessor Declarations
### 19.1 基本语法
- `get name(): Type { ... }`
- `set name(param: Type) { ... }`
- `native get/set name()`

### 19.2 规则
- 非原生必须有函数体
- 原生不能有函数体
- getter 必须有显式返回类型或可推断
- setter 必须有单个参数，无返回类型

### 19.3 编译时错误
- native accessor 有函数体
- 非原生 accessor 无函数体
- getter/setter 在调用表达式中使用（如函数调用）
- getter 返回类型不可推断
- setter 参数为可选参数
- accessor 名与其他实体同名
- 两个 getter 或两个 setter 同名

### 19.4 使用方式
- `name` 读取 → 调用 getter
- `name = value` 赋值 → 调用 setter
- getter 在赋值左侧 → 编译时错误
- setter 用于获取值 → 编译时错误

### 19.5 getter/setter 同名
- 不同签名允许共存
- getter 返回 long，setter 接收 string → OK

### 19.6 命名空间中
- 导出/限定名规则同其他命名空间实体

---

## 20. Pattern Matching — Destructuring Assignment
### 20.1 基本语法
- `[a, b, c] = array`
- `[a, , b] = array` （跳过元素）

### 20.2 数组解构
- 从数组提取值到变量
- 跳过元素（空位）
- 越界访问 → RangeError

### 20.3 元组解构
- 从元组提取值到变量
- 类型必须可赋值

### 20.4 编译时错误
- rhsExpression 非数组/元组类型
- 元素类型不可赋值给 lhsExpression
- 元组解构对应缺失元组元素
- lhs 超出 rhs 长度

---

## 附录：测试覆盖维度总览

| 序号 | 特性类别 | 正向测试 | 负向测试(CTE) | 运行时测试 | 边界值 |
|------|---------|---------|-------------|-----------|-------|
| 1 | Type char | 6 | 2 | 0 | 2 |
| 2 | FixedArray<T> | 5 | 4 | 2 | 1 |
| 3 | ValueArray<T> | 4 | 2 | 1 | 0 |
| 4 | Resizable Array Creation | 6 | 3 | 3 | 2 |
| 5 | Indexable Types | 6 | 4 | 1 | 1 |
| 6 | Iterable Types | 4 | 1 | 1 | 0 |
| 7 | Callable Types ($_invoke) | 5 | 1 | 0 | 1 |
| 8 | Callable Types ($_instantiate) | 6 | 4 | 0 | 2 |
| 9 | For-of Type Annotation | 1 | 1 | 0 | 0 |
| 10 | Explicit Function Overload | 8 | 7 | 0 | 1 |
| 11 | Explicit Class Method Overload | 7 | 6 | 0 | 1 |
| 12 | Explicit Interface Method Overload | 4 | 4 | 0 | 0 |
| 13 | Overload Name = Method Name | 3 | 2 | 0 | 0 |
| 14 | Native Functions/Methods/Constructors | 4 | 5 | 0 | 0 |
| 15 | Final Classes | 1 | 1 | 0 | 0 |
| 16 | Final Methods | 1 | 3 | 0 | 0 |
| 17 | Sealed Classes | 1 | 1 | 0 | 0 |
| 18 | Default Interface Methods | 2 | 0 | 0 | 0 |
| 19 | Functions with Receiver | 10 | 3 | 0 | 1 |
| 20 | Function Types with Receiver | 4 | 2 | 0 | 0 |
| 21 | Lambda with Receiver | 4 | 0 | 0 | 1 |
| 22 | Trailing Lambdas | 5 | 3 | 0 | 1 |
| 23 | Accessor Declarations | 6 | 6 | 0 | 0 |
| 24 | Destructuring Assignment | 3 | 4 | 1 | 0 |
| **合计** | | **106** | **69** | **9** | **13** |

---

> 文档版本：基于 `17_experimental.rst` (2021-2026)
> 总测试点估算：**~197 个测试用例**

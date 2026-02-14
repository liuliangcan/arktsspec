# ArkTS Spec Chapter 5 --- Generics 测试设计脑图

## Generics 总览

- 泛型声明必须实例化后使用
- 支持显式实例化
- 支持隐式实例化（仅函数/方法）
- Utility Types 语法类似泛型但属于内建类型系统

---

## 1. 泛型声明（Generic Declarations）

### 1.1 泛型适用实体

#### 1.1.1 class`<T>`
- **测试场景**: 泛型类声明
- **测试用例**:
  ```typescript
  class Container<T> {
    value: T

    constructor(value: T) {
      this.value = value
    }

    getValue(): T {
      return this.value
    }
  }

  let container = new Container<number>(42)
  ```
- **预期结果**: 泛型类正确声明和实例化

#### 1.1.2 interface`<T>`
- **测试场景**: 泛型接口声明
- **测试用例**:
  ```typescript
  interface IContainer<T> {
    value: T
    getValue(): T
  }

  class MyContainer<T> implements IContainer<T> {
    value: T
    constructor(value: T) {
      this.value = value
    }
    getValue(): T {
      return this.value
    }
  }
  ```
- **预期结果**: 泛型接口正确声明和实现

#### 1.1.3 type alias`<T>`
- **测试场景**: 泛型类型别名声明
- **测试用例**:
  ```typescript
  type MyArray<T> = T[]
  type Pair<K, V> = { key: K, value: V }

  let arr: MyArray<number> = [1, 2, 3]
  let pair: Pair<string, number> = { key: "age", value: 30 }
  ```
- **预期结果**: 泛型类型别名正确使用

#### 1.1.4 function`<T>`
- **测试场景**: 泛型函数声明
- **测试用例**:
  ```typescript
  function identity<T>(arg: T): T {
    return arg
  }

  let str = identity<string>("hello")
  let num = identity(123)  // 类型推断
  ```
- **预期结果**: 泛型函数正确调用

#### 1.1.5 method`<T>`
- **测试场景**: 泛型方法声明
- **测试用例**:
  ```typescript
  class Utils {
    identity<T>(arg: T): T {
      return arg
    }
  }

  let utils = new Utils()
  let result = utils.identity<string>("test")
  ```
- **预期结果**: 泛型方法正确调用

### 1.2 基础合法性

#### 1.2.1 泛型可声明 1 个或多个类型参数
- **测试场景**: 多类型参数
- **测试用例**:
  ```typescript
  class Pair<K, V> {
    key: K
    value: V

    constructor(key: K, value: V) {
      this.key = key
      this.value = value
    }
  }

  let pair = new Pair<string, number>("age", 30)
  ```
- **预期结果**: 多类型参数正确工作

#### 1.2.2 泛型实体未实例化不能作为具体类型使用

##### 显示实例化
- **测试场景**: 显示实例化泛型
- **测试用例**:
  ```typescript
  class Container<T> {
    value: T
  }

  let c: Container<number> = new Container<number>()
  ```
- **预期结果**: 显式实例化正确

##### 隐式实例化
- **测试场景**: 隐式实例化泛型
- **测试用例**:
  ```typescript
  function identity<T>(arg: T): T {
    return arg
  }

  let result = identity(123)  // T 被推断为 number
  ```
- **预期结果**: 隐式实例化正确

---

## 2. 类型参数（Type Parameters）

### 2.1 语法结构

#### 2.1.1 标识符作用域正确
- **测试场景**: 类型参数作用域
- **测试用例**:
  ```typescript
  class Container<T> {
    value: T

    getValue(): T {
      return this.value
    }

    setValue(value: T): void {
      this.value = value
    }
  }
  ```
- **预期结果**: 类型参数在整个声明中可用

#### 2.1.2 可带 constraint
- **测试场景**: 类型参数约束
- **测试用例**:
  ```typescript
  class Container<T extends number> {
    value: T
  }

  let c = new Container<number>()
  ```
- **预期结果**: 约束正确应用

#### 2.1.3 可带 default
- **测试场景**: 类型参数默认值
- **测试用例**:
  ```typescript
  class Container<T = number> {
    value: T
  }

  let c1 = new Container()  // T = number
  let c2 = new Container<string>()  // T = string
  ```
- **预期结果**: 默认值正确应用

#### 2.1.4 可带 variance（in / out）
- **测试场景**: 类型参数变型
- **测试用例**:
  ```typescript
  class Producer<out T> {
    private value: T
    constructor(value: T) {
      this.value = value
    }
    produce(): T {
      return this.value
    }
  }

  class Consumer<in T> {
    consume(value: T): void {
      // process value
    }
  }
  ```
- **预期结果**: 变型修饰符正确应用

### 2.2 类型参数约束（Constraint: extends）

#### 2.2.1 合法约束实例化

##### T extends Base → 传 Base/Derived
- **测试场景**: 继承约束
- **测试用例**:
  ```typescript
  class Base {}
  class Child extends Base {}

  class G<T extends Base> {}

  let a: G<Base> = new G<Base>()
  let b: G<Child> = new G<Child>()
  ```
- **预期结果**: Base 和 Derived 类型都满足约束

###### 负向违反父类约束
```typescript
class Base {}
class Other {}

class G<T extends Base> {}

let x: G<Other> = new G<Other>()  // 编译错误
```

##### T extends A | B → 传 A/传 B
- **测试场景**: 联合类型约束
- **测试用例**:
  ```typescript
  class A {}
  class B {}
  class C {}

  class G<T extends A | B> {}

  let g1: G<A> = new G<A>()
  let g2: G<B> = new G<B>()
  ```
- **预期结果**: A 和 B 类型都满足联合约束

###### 负向违反联合类型约束
```typescript
class A {}
class B {}
class C {}

class G<T extends A | B> {}

let g: G<C> = new G<C>()  // 编译错误
```

#### 2.2.2 非法约束实例化（CTE）

##### 传入无继承关系类型
- **测试场景**: 无继承关系
- **测试用例**:
  ```typescript
  class A {}
  class B {}

  class G<T extends A> {}

  let g: G<B> = new G<B>()  // 编译错误
  ```
- **预期结果**: 编译错误

##### 传入 Object 不满足联合约束
- **测试场景**: Object 类型不满足联合约束
- **测试用例**:
  ```typescript
  class A {}
  class B {}

  class G<T extends A | B> {}

  let g: G<Object> = new G<Object>()  // 编译错误
  ```
- **预期结果**: 编译错误

##### 字面量不在字面量联合中
- **测试场景**: 字面量约束
- **测试用例**:
  ```typescript
  class Exotic<T extends "aa" | "bb"> {}

  let e1 = new Exotic<"aa">()  // OK
  let e2 = new Exotic<"cc">()  // 编译错误
  ```
- **预期结果**: 字面量类型正确约束

#### 2.2.3 keyof 约束

##### T extends keyof A → 使用存在的 key
- **测试场景**: keyof 约束
- **测试用例**:
  ```typescript
  class A {
    f1: number = 0
    f2: string = ""
  }

  class B<T extends keyof A> {}

  let b1 = new B<"f1">()  // OK
  ```
- **预期结果**: 已存在的 key 满足约束

##### 非法 key 报错
- **测试场景**: 非法 key
- **测试用例**:
  ```typescript
  class A {
    f1: number = 0
  }

  class B<T extends keyof A> {}

  let b2 = new B<"f2">()  // 编译错误，f2 不存在
  ```
- **预期结果**: 编译错误

##### 传 keyof A 本身
- **测试场景**: keyof A 类型本身
- **测试用例**:
  ```typescript
  class A {
    f1: number = 0
    f2: string = ""
  }

  class B<T extends keyof A> {}

  let b3 = new B<keyof A>()  // OK
  ```
- **预期结果**: keyof A 类型本身满足约束

#### 2.2.4 依赖型类型参数

##### S extends T 合法依赖
- **测试场景**: 类型参数依赖
- **测试用例**:
  ```typescript
  class G<T, S extends T> {}

  class Base {}
  class Child extends Base {}

  let x: G<Base, Child>  // OK
  ```
- **预期结果**: 依赖关系正确

##### 错误依赖报错
- **测试场景**: 错误的依赖关系
- **测试用例**:
  ```typescript
  class G<T, S extends T> {}

  class Base {}
  class Other {}

  let y: G<Base, Other>  // 编译错误
  ```
- **预期结果**: 编译错误

##### 循环依赖报错

###### T extends T
```typescript
class C<T extends T> {}  // 编译错误
```

###### T extends R, R extends T
```typescript
class D<T extends R, R extends T> {}  // 编译错误
```

###### T extends R, R extends T | undefined
```typescript
class E<T extends R, R extends T | undefined> {}  // 编译错误
```

#### 2.2.5 非空约束传播

##### T extends 非空类型 → T 不允许 null/undefined
- **测试场景**: 非空约束传播
- **测试用例**:
  ```typescript
  class G<T extends number> {
    value: T
  }

  let g: G<number | null> = new G<number | null>()  // 编译错误
  ```
- **预期结果**: 编译错误，T 必须是非空的

### 2.3 类型参数默认值（Default Types）

#### 2.3.1 合法默认

##### 单参数默认类型
- **测试场景**: 单个类型参数默认值
- **测试用例**:
  ```typescript
  class A<T = number> {
    value: T
    constructor(v: T) {
      this.value = v
    }
  }

  let a = new A(10)  // T = number
  ```
- **预期结果**: 默认值正确应用

##### 多参数尾部默认
- **测试场景**: 多个类型参数，尾部默认
- **测试用例**:
  ```typescript
  class A<T, S = number> {
    value: T
    index: S
    constructor(v: T) {
      this.value = v
    }
  }

  let a = new A<string>("test")  // T = string, S = number
  ```
- **预期结果**: 尾部默认值正确应用

##### 类默认类型被继承使用
- **测试场景**: 继承使用默认类型
- **测试用例**:
  ```typescript
  class Base<T = number> {
    value: T
  }

  class Derived extends Base {
    constructor() {
      super()
      this.value = 10  // T = number
    }
  }
  ```
- **预期结果**: 默认类型正确继承

##### 函数默认类型参与推断
- **测试场景**: 函数默认类型推断
- **测试用例**:
  ```typescript
  function foo<T = string>(x: T): T {
    return x
  }

  let s = foo("abc")  // T = string
  let n = foo<number>(123)  // T = number
  ```
- **预期结果**: 默认类型参与类型推断

#### 2.3.2 默认类型使用

##### 省略类型参数自动补默认
- **测试场景**: 省略类型参数
- **测试用例**:
  ```typescript
  class Container<T = string> {
    value: T
  }

  let c = new Container()  // T = string
  ```
- **预期结果**: 自动使用默认类型

##### 显式提供覆盖默认
- **测试场景**: 显式提供类型参数
- **测试用例**:
  ```typescript
  class Container<T = string> {
    value: T
  }

  let c = new Container<number>()  // T = number
  ```
- **预期结果**: 显式类型覆盖默认值

#### 2.3.3 非法默认（CTE）

##### 有默认的参数后面出现无默认参数
- **测试场景**: 默认参数顺序错误
- **测试用例**:
  ```typescript
  class C<T = number, U> {}  // 编译错误
  ```
- **预期结果**: 编译错误

##### 默认值引用后声明参数
- **测试场景**: 默认值引用顺序错误
- **测试用例**:
  ```typescript
  class C<T = U, U = number> {}  // 编译错误
  ```
- **预期结果**: 编译错误

##### 默认值循环引用
- **测试场景**: 循环引用默认值
- **测试用例**:
  ```typescript
  class C<T = U, U = T> {}  // 编译错误
  ```
- **预期结果**: 编译错误

### 2.4 类型参数变型（Variance）

#### 2.4.1 out（协变）

##### 可用作返回类型
- **测试场景**: out 用于返回类型
- **测试用例**:
  ```typescript
  class Producer<out T> {
    produce(): T {
      // ...
    }
  }
  ```
- **预期结果**: out 类型参数可用作返回类型

##### 可用于 readonly 字段类型
- **测试场景**: out 用于 readonly 字段
- **测试用例**:
  ```typescript
  class Producer<out T> {
    readonly value: T
    constructor(v: T) {
      this.value = v
    }
    get(): T {
      return this.value
    }
  }
  ```
- **预期结果**: out 类型参数可用于 readonly 字段

##### 可作为构造函数参数
- **测试场景**: out 用于构造函数参数
- **测试用例**:
  ```typescript
  class Producer<out T> {
    constructor(value: T) {
      // ...
    }
  }
  ```
- **预期结果**: out 类型参数可作为构造函数参数

##### ❌ 普通字段类型
- **测试场景**: out 不能用于普通字段
- **测试用例**:
  ```typescript
  class Bad<out T> {
    value: T  // 编译错误
  }
  ```
- **预期结果**: 编译错误

##### ❌ 方法参数类型
- **测试场景**: out 不能用于方法参数
- **测试用例**:
  ```typescript
  class Bad<out T> {
    method(value: T): void {}  // 编译错误
  }
  ```
- **预期结果**: 编译错误

#### 2.4.2 in（逆变）

##### 可用作方法参数类型
- **测试场景**: in 用于方法参数
- **测试用例**:
  ```typescript
  class Consumer<in T> {
    consume(v: T) {}
  }
  ```
- **预期结果**: in 类型参数可用作方法参数

##### ❌ 返回类型
- **测试场景**: in 不能用于返回类型
- **测试用例**:
  ```typescript
  class Bad<in T> {
    produce(): T {  // 编译错误
      throw 0
    }
  }
  ```
- **预期结果**: 编译错误

##### ❌ 字段类型
- **测试场景**: in 不能用于字段类型
- **测试用例**:
  ```typescript
  class Bad<in T> {
    field: T  // 编译错误
  }
  ```
- **预期结果**: 编译错误

#### 2.4.3 invariant（默认）

##### 可用于任意位置
- **测试场景**: 不变型可用于任何位置
- **测试用例**:
  ```typescript
  class Container<T> {
    value: T

    getValue(): T {
      return this.value
    }

    setValue(value: T): void {
      this.value = value
    }
  }
  ```
- **预期结果**: 不变型类型参数可用于任意位置

#### 2.4.4 函数类型中的变型传递

##### in → out
- **测试场景**: 函数参数类型变型传递
- **测试用例**:
  ```typescript
  class A {
    method<in T>(x: T): void {}
  }

  class B {
    method<out T>(): T { return null as T }
  }
  ```
- **预期结果**: 变型在函数类型中正确传递

##### out → in
- **测试场景**: 返回类型变型传递

##### 多层嵌套 in/out 交替传播
- **测试场景**: 多层嵌套的变型传播

#### 2.4.5 非法情况（CTE）

##### 函数或方法自身的类型参数带 variance 修饰符
- **测试场景**: 函数/方法类型参数使用 variance
- **测试用例**:
  ```typescript
  class A {
    method<out T>(x: T): T { return x }  // 编译错误
  }

  function foo<in T>(x: T) {}  // 编译错误
  ```
- **预期结果**: 编译错误，函数/方法的类型参数不能带 variance 修饰符

---

## 3. 泛型实例化（Generic Instantiation）

### 3.1 类型参数数量检查

#### 3.1.1 类型参数数量匹配
- **测试场景**: 正确的类型参数数量
- **测试用例**:
  ```typescript
  class Pair<K, V> {}

  let p: Pair<string, number> = new Pair<string, number>()
  ```
- **预期结果**: 类型参数数量正确

#### 3.1.2 多给类型参数报错
- **测试场景**: 过多的类型参数
- **测试用例**:
  ```typescript
  class Container<T> {}

  let c: Container<string, number>  // 编译错误
  ```
- **预期结果**: 编译错误

#### 3.1.3 少给类型参数报错
- **测试场景**: 过少的类型参数
- **测试用例**:
  ```typescript
  class Pair<K, V> {}

  let p: Pair<string>  // 编译错误
  ```
- **预期结果**: 编译错误

### 3.2 约束检查

#### 3.2.1 类型参数满足约束
- **测试场景**: 类型参数满足约束
- **测试用例**:
  ```typescript
  class Base {}
  class Derived extends Base {}

  class Container<T extends Base> {}

  let c: Container<Derived> = new Container<Derived>()
  ```
- **预期结果**: 约束满足

#### 3.2.2 不满足时报错
- **测试场景**: 不满足约束
- **测试用例**:
  ```typescript
  class Base {}
  class Other {}

  class Container<T extends Base> {}

  let c: Container<Other>  // 编译错误
  ```
- **预期结果**: 编译错误

### 3.3 类型区分性

#### 3.3.1 不同泛型声明实例化互不兼容
- **测试场景**: 不同泛型实例化
- **测试用例**:
  ```typescript
  class A<T> {}
  class B<T> {}

  let a: A<number> = new A<number>()
  let b: B<number> = new B<number>()

  // a = b  // 编译错误
  ```
- **预期结果**: 不同泛型实例化不兼容

#### 3.3.2 同一泛型不同类型参数实例化互不兼容
- **测试场景**: 同一泛型不同类型参数
- **测试用例**:
  ```typescript
  class Container<T> {}

  let c1: Container<string> = new Container<string>()
  let c2: Container<number> = new Container<number>()

  // c1 = c2  // 编译错误
  ```
- **预期结果**: 不同类型参数实例化不兼容

---

## 4. 显式泛型实例化（Explicit Instantiation）

### 4.1 类
- **测试场景**: 显式实例化类
- **测试用例**:
  ```typescript
  class G<T> {}

  let g: G<number> = new G<number>()
  ```
- **预期结果**: 类显式实例化成功

### 4.2 方法
- **测试场景**: 显式实例化方法
- **测试用例**:
  ```typescript
  class A {
    method<T>(x: T): T { return x }
  }

  let a = new A()
  let r = a.method<string>("hello")
  ```
- **预期结果**: 方法显式实例化成功

### 4.3 函数
- **测试场景**: 显式实例化函数
- **测试用例**:
  ```typescript
  function foo<T>(x: T): T { return x }

  let v = foo<number>(123)
  ```
- **预期结果**: 函数显式实例化成功

### 4.4 Type Alias
- **测试场景**: 显式实例化类型别名
- **测试用例**:
  ```typescript
  type MyArray<T> = T[]

  let arr: MyArray<boolean> = [true, false]
  ```
- **预期结果**: 类型别名显式实例化成功

### 4.5 非法情况

#### 4.5.1 非泛型实体提供类型参数（CTE）
- **测试场景**: 非泛型实体提供类型参数
- **测试用例**:
  ```typescript
  class A {}

  let a: A<number>  // 编译错误
  ```
- **预期结果**: 编译错误

#### 4.5.2 类型参数数量不匹配
- **测试场景**: 类型参数数量不匹配
- **测试用例**:
  ```typescript
  class Pair<K, V> {}

  let p: Pair<number>  // 编译错误，少一个
  ```
- **预期结果**: 编译错误

#### 4.5.3 类型实参不满足约束
- **测试场景**: 类型实参不满足约束
- **测试用例**:
  ```typescript
  class Base {}
  class Other {}

  class G<T extends Base> {}

  let g: G<Other>  // 编译错误
  ```
- **预期结果**: 编译错误

---

## 5. 隐式泛型实例化（Implicit Instantiation）

### 5.1 函数推断

#### 5.1.1 根据参数类型推断
- **测试场景**: 从参数类型推断
- **测试用例**:
  ```typescript
  function foo<T>(x: T, y: T) {}

  foo(1, 2)  // T = number
  ```
- **预期结果**: 类型从参数推断

#### 5.1.2 根据回调返回类型推断
- **测试场景**: 从回调返回类型推断
- **测试用例**:
  ```typescript
  function process<P, R>(arg: P, cb: (p: P) => R): R {
    return cb(arg)
  }

  let r = process(123, x => x.toString())  // P = number, R = string
  ```
- **预期结果**: 类型从回调推断

#### 5.1.3 无法推断时报错
- **测试场景**: 无法推断类型
- **测试用例**:
  ```typescript
  function bar<T>(x: number) {}

  bar(1)  // 编译错误，无法推断 T
  ```
- **预期结果**: 编译错误

### 5.2 方法默认类型参数

#### 5.2.1 方法<U = T> 使用类 T 作为默认
- **测试场景**: 方法使用类的类型参数作为默认
- **测试用例**:
  ```typescript
  class A<T> {
    foo<U = T>(p: U) {}
  }

  class T1 {}
  class T2 {}

  new A<T1>().foo(new T2())  // U 被推导为 T2
  ```
- **预期结果**: U 被推导为 T2

#### 5.2.2 有参数时优先用参数类型推断
- **测试场景**: 参数类型推断优先

#### 5.2.3 无参数时使用默认类型
- **测试场景**: 无参数时使用默认类型
- **测试用例**:
  ```typescript
  class A<T> {
    field!: T
    bar<U = T>() {
      let x: U = this.field
    }
  }

  class T1 {}

  new A<T1>().bar()  // U = T1
  ```
- **预期结果**: 使用默认类型 T

---

## 6. Utility Types

### 6.1 Awaited`<T>`

#### 6.1.1 解包 Promise`<T>`
- **测试场景**: 解包单层 Promise
- **测试用例**:
  ```typescript
  type A = Awaited<Promise<string>>
  let a: A = "ok"
  console.log(a)  // "ok"
  ```
- **预期结果**: Promise 解包成功

#### 6.1.2 多层 Promise 递归解包
- **测试场景**: 多层 Promise 解包
- **测试用例**:
  ```typescript
  type B = Awaited<Promise<Promise<number>>>
  let b: B = 123
  console.log(b)  // 123
  ```
- **预期结果**: 递归解包多层 Promise

#### 6.1.3 联合类型中 Promise 解包
- **测试场景**: 联合类型中的 Promise
- **测试用例**:
  ```typescript
  type C = Awaited<boolean | Promise<number>>
  let c1: C = true
  let c2: C = 1
  console.log(c1, c2)  // true 1
  ```
- **预期结果**: 联合类型中的 Promise 正确解包

#### 6.1.4 非 Promise 类型保持不变
- **测试场景**: 非 Promise 类型
- **测试用例**:
  ```typescript
  type D = Awaited<Object>
  let d: D = new Object()
  console.log(d)
  ```
- **预期结果**: 非 Promise 类型保持不变

#### 6.1.5 Promise 包裹函数类型（遇到函数停止递归）
- **测试场景**: Promise 包裹函数类型
- **测试用例**:
  ```typescript
  type F = Awaited<Promise<(p: Promise<string>) => Promise<number>>>
  let f: F = (p: Promise<string>) => Promise.resolve(1)
  ```
- **预期结果**: 遇到函数停止递归
- **注意**: 问题待确认

#### 6.1.6 Promise 包裹数组（遇到数组停止）
- **测试场景**: Promise 包裹数组

#### 6.1.7 子类型关系保持
- **测试场景**: 子类型关系保持
- **测试用例**:
  ```typescript
  class Super {}
  class Sub extends Super {}

  function foo<T extends Super>(p: Awaited<T>) {}
  function bar<T extends Sub>(p: Awaited<T>) {
    foo(p)  // 应合法：Awaited<Sub> <: Awaited<Super>
  }
  ```
- **预期结果**: 子类型关系保持

### 6.2 NonNullable`<T>`

#### 6.2.1 移除 null
- **测试场景**: 移除 null 类型
- **测试用例**:
  ```typescript
  type X = Object | null | undefined
  type Y = NonNullable<X>

  let y: Y = new Object()
  ```
- **预期结果**: null 被移除

#### 6.2.2 移除 undefined
- **测试场景**: 移除 undefined 类型

#### 6.2.3 泛型字段变为非空
- **测试场景**: 泛型字段变为非空
- **测试用例**:
  ```typescript
  class A<T> {
    field: NonNullable<T>
    constructor(f: NonNullable<T>) {
      this.field = f
    }
  }

  new A<Object | null>(new Object())
  ```
- **预期结果**: 字段类型变为非空

#### 6.2.4 构造函数传值必须非空
- **测试场景**: 构造函数必须传非空值

#### 6.2.5 不能赋 null
- **测试场景**: 不能赋 null
- **测试用例**:
  ```typescript
  let z: NonNullable<string | null> = null  // 编译错误
  ```
- **预期结果**: 编译错误

### 6.3 Partial`<T>`

#### 6.3.1 所有属性变 optional
- **测试场景**: 所有属性变可选
- **测试用例**:
  ```typescript
  interface Issue {
    title: string
    desc: string
  }

  let p: Partial<Issue> = { title: "a" }
  console.log(p.title)  // a
  ```
- **预期结果**: 所有属性变为可选

#### 6.3.2 ArkTS 的 Partial 只保留数据属性，不保留任何方法（包括普通方法\getter\setter）
- **测试场景**: Partial 不保留方法
- **测试用例**:
  ```typescript
  class User {
    id: number = 0
    name: string = ""

    get displayName(): string {
      return this.name
    }

    set rename(v: string) {
      this.name = v
    }

    login(): void {}
  }

  function updateUser(u: Partial<User>) {
    if (u.name !== undefined) {
      console.log(u.name)
    }
  }

  updateUser({ name: "Tom" })
  updateUser({ id: 10 })
  updateUser({ login: () => {} })  // 编译错误，没有 login
  ```
- **预期结果**: 编译错误，Partial 不保留方法

#### 6.3.3 必须使用对象字面量初始化
- **测试场景**: 必须使用对象字面量
- **测试用例**:
  ```typescript
  interface I { a: number }
  let i: I = { a: 1 }
  ```
- **预期结果**: 使用对象字面量初始化

#### 6.3.4 T 不可赋值给 Partial`<T>`
- **测试场景**: T 不能赋值给 Partial<T>
- **测试用例**:
  ```typescript
  interface I { a: number }
  let i: I = { a: 1 }
  let p: Partial<I> = i  // 编译错误
  ```
- **预期结果**: 编译错误

### 6.4 Required`<T>`

#### 6.4.1 所有属性变 required
- **测试场景**: 所有属性变为必需
- **测试用例**:
  ```typescript
  interface Issue {
    title?: string
    description?: string
  }

  let c: Required<Issue> = {
    title: "aa",
    description: "bb"
  }
  ```
- **预期结果**: 所有属性变为必需

#### 6.4.2 缺少属性时报错
- **测试场景**: 缺少属性时报错
- **测试用例**:
  ```typescript
  interface Issue {
    title?: string
    description?: string
  }

  let c: Required<Issue> = {
    title: "aa"  // 编译错误，缺少 description
  }
  ```
- **预期结果**: 编译错误

#### 6.4.3 方法不包含
- **测试场景**: 方法不包含在 Required 中

### 6.5 Readonly`<T>`

#### 6.5.1 所有属性变 readonly，修改时报错
- **测试场景**: 所有属性变为只读
- **测试用例**:
  ```typescript
  interface I { a: number }
  let x: Readonly<I> = { a: 1 }
  x.a = 2  // 编译错误
  ```
- **预期结果**: 编译错误

#### 6.5.2 T 可赋值给 Readonly`<T>`
- **测试场景**: T 可赋值给 Readonly<T>
- **测试用例**:
  ```typescript
  class A {
    f1: string = ""
    f2: number = 1
    f3: boolean = true
  }

  let x = new A()
  let y: Readonly<A> = x  // ✅ 合法
  ```
- **预期结果**: 赋值成功

### 6.6 Record<K, V>

#### 6.6.1 K 合法类型

##### number
- **测试场景**: number 作为 key
- **测试用例**:
  ```typescript
  type R1 = Record<number, Object>
  ```
- **预期结果**: number 是合法的 key 类型

##### string
- **测试场景**: string 作为 key

##### string 字面量
- **测试场景**: string 字面量作为 key
- **测试用例**:
  ```typescript
  type R1 = Record<number, Object>   // ✅ OK
  type R2 = Record<boolean, Object>  // ❌ 编译错误
  type R3 = Record<"salary" | "bonus", Object> // ✅ OK
  type R4 = Record<"salary" | boolean, Object> // ❌ 编译错误
  type R5 = Record<"salary" | number, Object> // ✅ OK
  type R6 = Record<string | number, Object>  // ✅ OK
  ```
- **预期结果**: string 字面量是合法的 key 类型

##### 上述类型组成的 union
- **测试场景**: 联合类型作为 key

#### 6.6.2 非法 K（CTE）

##### boolean
- **测试场景**: boolean 作为 key（非法）
- **测试用例**:
  ```typescript
  type R = Record<boolean, Object>  // 编译错误
  ```
- **预期结果**: 编译错误

##### object
- **测试场景**: object 作为 key（非法）

##### 含非法成员的 union
- **测试场景**: 包含非法成员的联合类型

#### 6.6.3 行为测试

##### 对象字面量初始化
- **测试场景**: 对象字面量初始化
- **测试用例**:
  ```typescript
  type Keys = "a" | "b"
  let r: Record<Keys, int> = {
    'a': 1,
    'b': 2
  }
  ```
- **预期结果**: 正确初始化

##### 索引赋值类型检查
- **测试场景**: 索引赋值类型检查

### 6.7 ReturnType`<T>`

#### 6.7.1 普通函数类型
- **测试场景**: 普通函数返回类型
- **测试用例**:
  ```typescript
  type A = ReturnType<() => string>
  // 等价于：type A = string
  ```
- **预期结果**: 正确提取返回类型

#### 6.7.2 泛型函数类型
- **测试场景**: 泛型函数返回类型

#### 6.7.3 Function → Any
- **测试场景**: Function 类型
- **测试用例**:
  ```typescript
  type A = ReturnType<Function>  // Any
  let a: A = 123
  ```
- **预期结果**: 返回 Any

#### 6.7.4 never → never
- **测试场景**: never 返回类型

#### 6.7.5 非函数类型报错
- **测试场景**: 非函数类型
- **测试用例**:
  ```typescript
  type A = ReturnType<number>  // 编译错误
  ```
- **预期结果**: 编译错误

### 6.8 Utility 类型私有字段

#### 6.8.1 私有字段存在但不可访问
- **测试场景**: 私有字段存在但不可访问

#### 6.8.2 对象字面量不能声明私有字段
- **测试场景**: 对象字面量不能声明私有字段

#### 6.8.3 类实例可赋值给 Utility 类型
- **测试场景**: 类实例可赋值给 Utility 类型

### 6.9 Utility 类型嵌套

#### 6.9.1 Required<Readonly`<T>`>
- **测试场景**: Required 和 Readonly 嵌套

#### 6.9.2 Readonly<Partial`<T>`>
- **测试场景**: Readonly 和 Partial 嵌套
- **测试用例**:
  ```typescript
  interface I { a?: string }

  let x: Required<Readonly<I>> = { a: "ok" }
  x.a = "no"  // 编译错误，readonly
  ```
- **预期结果**: 编译错误

#### 6.9.3 多层嵌套行为叠加验证
- **测试场景**: 多层嵌套行为叠加

---

## 7. 编译期错误覆盖（CTE 必测）

### 7.1 违反 extends 约束
- **测试场景**: 违反类型约束
- **预期结果**: 编译错误

### 7.2 默认类型顺序错误
- **测试场景**: 默认类型参数顺序错误
- **预期结果**: 编译错误

### 7.3 默认类型循环引用
- **测试场景**: 默认类型循环引用
- **预期结果**: 编译错误

### 7.4 variance 使用错误
- **测试场景**: variance 修饰符使用错误
- **预期结果**: 编译错误

### 7.5 非泛型实体提供类型参数
- **测试场景**: 非泛型实体提供类型参数
- **预期结果**: 编译错误

### 7.6 隐式推断失败
- **测试场景**: 隐式类型推断失败
- **预期结果**: 编译错误

### 7.7 Record 非法 key
- **测试场景**: Record 使用非法 key 类型
- **预期结果**: 编译错误

### 7.8 ReturnType 非函数
- **测试场景**: ReturnType 用于非函数类型
- **预期结果**: 编译错误

### 7.9 Utility 类型参数不是 class/interface
- **测试场景**: Utility 类型参数不是 class/interface
- **预期结果**: 编译错误

---

## 测试优先级

### P0 - 核心功能（必须测试）
- 泛型声明（class, interface, type alias, function, method）
- 类型参数约束（extends）
- 显式泛型实例化
- 隐式泛型实例化（函数推断）

### P1 - 重要功能（应该测试）
- 类型参数默认值
- 类型参数变型（in / out）
- keyof 约束
- 依赖型类型参数
- Utility Types（Awaited, NonNullable, Partial, Required, Readonly, Record, ReturnType）

### P2 - 边界情况（可以测试）
- 循环依赖检测
- 非空约束传播
- Utility 类型嵌套
- 私有字段处理
- 复杂的约束组合

---

## 测试覆盖率目标

| 功能模块 | 覆盖率目标 |
|---------|-----------|
| 泛型声明 | 100% |
| 类型参数 | 100% |
| 类型参数约束 | 100% |
| 类型参数默认值 | 100% |
| 类型参数变型 | 100% |
| 泛型实例化 | 100% |
| 显式实例化 | 100% |
| 隐式实例化 | 100% |
| Utility Types | 100% |
| 编译错误 | 100% |

---

## 关键规则验证

### 规则 1: 泛型必须实例化
- **规则**: 泛型声明必须实例化后才能作为具体类型使用
- **测试**: 见 1.2.2

### 规则 2: 类型参数约束
- **规则**: 类型参数必须满足 extends 约束
- **测试**: 见 2.2

### 规则 3: 默认类型参数顺序
- **规则**: 有默认值的类型参数必须在无默认值的参数之后
- **测试**: 见 2.3.3

### 规则 4: 变型规则
- **规则**: out 只能用于返回位置，in 只能用于参数位置
- **测试**: 见 2.4

### 规则 5: Utility Types 行为
- **规则**: Partial 只保留数据属性，不保留方法
- **测试**: 见 6.3.2

### 规则 6: Record key 类型
- **规则**: Record 的 key 类型只能是 number, string, string 字面量或它们的联合
- **测试**: 见 6.6

---

## 注意事项

1. **⚠️ 特殊行为**:
   - Partial 不保留方法、getter 和 setter
   - Awaited 遇到函数和数组时停止递归
   - T 不可赋值给 Partial<T>
   - T 可赋值给 Readonly<T>

2. **测试原则**:
   - 严格遵循 ArkTS 泛型规范
   - 不假设 TypeScript 特性
   - 所有测试用例必须可编译（除非测试错误场景）
   - 验证所有关键规则

3. **测试工具**:
   - 使用 ArkTS 编译器进行编译测试
   - 使用运行时测试验证类型推断
   - 使用类型检查工具验证约束

4. **与 TypeScript 的差异**:
   - ArkTS 对泛型有更严格的约束检查
   - Partial 行为与 TypeScript 不同
   - 变型修饰符的处理更严格

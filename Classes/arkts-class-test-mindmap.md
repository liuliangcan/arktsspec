# ArkTS Class 测试设计脑图

## 1. 类声明测试

### 1.1 基本类声明
- **测试场景**: 声明空类
- **测试用例**:
  ```typescript
  class EmptyClass {}
  let obj: EmptyClass = new EmptyClass()
  ```
- **预期结果**: 编译通过，空类可以实例化

### 1.2 带字段的类声明
- **测试场景**: 声明包含字段的类
- **测试用例**:
  ```typescript
  class Person {
    name: string
    age: number

    constructor(name: string, age: number) {
      this.name = name
      this.age = age
    }
  }

  let p: Person = new Person("Alice", 30)
  ```
- **预期结果**: 类声明成功，字段可正常访问

### 1.3 带方法的类声明
- **测试场景**: 声明包含方法的类
- **测试用例**:
  ```typescript
  class Calculator {
    add(a: number, b: number): number {
      return a + b
    }

    subtract(a: number, b: number): number {
      return a - b
    }
  }

  let calc: Calculator = new Calculator()
  let sum: number = calc.add(10, 5)
  ```
- **预期结果**: 类声明成功，方法可正常调用

### 1.4 完整类声明
- **测试场景**: 声明包含字段、构造函数、方法的完整类
- **测试用例**:
  ```typescript
  class MyClass {
    private field: string

    constructor(field: string) {
      this.field = field
    }

    public method(): string {
      return this.field
    }
  }

  let obj: MyClass = new MyClass("test")
  let result: string = obj.method()
  ```
- **预期结果**: 完整类声明成功

---

## 2. 访问修饰符测试

### 2.1 Public 修饰符（默认）
- **测试场景**: 使用 public 修饰符
- **测试用例**:
  ```typescript
  class Example {
    public publicField: string = "public"
    public publicMethod(): string {
      return this.publicField
    }
  }

  let obj: Example = new Example()
  let x: string = obj.publicField
  let y: string = obj.publicMethod()
  ```
- **预期结果**: public 成员可从任何地方访问

### 2.2 Private 修饰符
- **测试场景**: 使用 private 修饰符
- **测试用例**:
  ```typescript
  class Example {
    private privateField: string = "private"

    public getPrivateField(): string {
      return this.privateField  // 类内部可访问
    }
  }

  let obj: Example = new Example()
  // obj.privateField  // 应该编译错误：外部不可访问
  let result: string = obj.getPrivateField()
  ```
- **预期结果**: private 成员仅类内部可访问

### 2.3 Protected 修饰符
- **测试场景**: 使用 protected 修饰符
- **测试用例**:
  ```typescript
  class Parent {
    protected protectedField: string = "protected"
  }

  class Child extends Parent {
    public accessProtected(): string {
      return this.protectedField  // 子类可访问
    }
  }

  let obj: Child = new Child()
  // obj.protectedField  // 应该编译错误：外部不可访问
  let result: string = obj.accessProtected()
  ```
- **预期结果**: protected 成员类和子类可访问

### 2.4 Readonly 修饰符
- **测试场景**: 使用 readonly 修饰符
- **测试用例**:
  ```typescript
  class Example {
    readonly readonlyField: string = "readonly"

    constructor(value: string) {
      this.readonlyField = value  // 构造函数中可设置
    }

    public tryModify(): void {
      // this.readonlyField = "new"  // 应该编译错误：构造后不可修改
    }
  }

  let obj: Example = new Example("test")
  // obj.readonlyField = "new"  // 应该编译错误
  ```
- **预期结果**: readonly 字段只能初始化一次

### 2.5 Static 修饰符
- **测试场景**: 使用 static 修饰符
- **测试用例**:
  ```typescript
  class Example {
    static staticField: string = "static"

    public static staticMethod(): string {
      return this.staticField
    }
  }

  let x: string = Example.staticField
  let y: string = Example.staticMethod()
  ```
- **预期结果**: static 成员属于类，不属于实例

### 2.6 修饰符组合
- **测试场景**: 组合使用多个修饰符
- **测试用例**:
  ```typescript
  class Example {
    public static readonly staticReadonly: string = "value"
    private static readonly privateStatic: string = "secret"

    public getPrivateStatic(): string {
      return this.privateStatic
    }
  }

  let x: string = Example.staticReadonly
  let y: string = new Example().getPrivateStatic()
  ```
- **预期结果**: 修饰符组合正确生效

---

## 3. 构造函数测试

### 3.1 主构造函数
- **测试场景**: 带参数的主构造函数
- **测试用例**:
  ```typescript
  class Person {
    name: string
    age: number

    constructor(name: string, age: number) {
      this.name = name
      this.age = age
    }
  }

  let p: Person = new Person("Alice", 30)
  ```
- **预期结果**: 构造函数正确初始化字段

### 3.2 参数属性构造函数
- **测试场景**: 使用参数属性简化构造函数
- **测试用例**:
  ```typescript
  class Person {
    constructor(private name: string, public age: number) {}

    public introduce(): string {
      return `I'm ${this.name}, ${this.age} years old`
    }
  }

  let p: Person = new Person("Alice", 30)
  let intro: string = p.introduce()
  ```
- **预期结果**: 参数属性自动声明并初始化字段

### 3.3 重载构造函数
- **测试场景**: 定义重载构造函数
- **测试用例**:
  ```typescript
  class Point {
    x: number
    y: number

    constructor(x: number, y: number)
    constructor(coord: [number, number])
    constructor(xOrCoord: number | [number, number], y?: number) {
      if (Array.isArray(xOrCoord)) {
        this.x = xOrCoord[0]
        this.y = xOrCoord[1]
      } else {
        this.x = xOrCoord
        this.y = y!
      }
    }
  }

  let p1: Point = new Point(10, 20)
  let p2: Point = new Point([10, 20])
  ```
- **预期结果**: 重载构造函数根据参数类型正确调用

### 3.4 无参构造函数
- **测试场景**: 不定义构造函数（使用默认）
- **测试用例**:
  ```typescript
  class Simple {
    value: number = 10
  }

  let obj: Simple = new Simple()
  ```
- **预期结果**: 使用默认无参构造函数

### 3.5 子类构造函数调用 super()
- **测试场景**: 子类构造函数必须调用 super()
- **测试用例**:
  ```typescript
  class Parent {
    constructor(protected name: string) {}
  }

  class Child extends Parent {
    constructor(name: string, private age: number) {
      super(name)  // 必须调用 super()
    }
  }

  let c: Child = new Child("Alice", 30)
  ```
- **预期结果**: 子类构造函数正确调用父类构造函数

### 3.6 缺少 super() 调用（应该编译错误）
- **测试场景**: 子类构造函数未调用 super()
- **测试用例**:
  ```typescript
  class Parent {
    constructor(protected name: string) {}
  }

  // 应该编译错误：缺少 super() 调用
  class Child extends Parent {
    constructor(private age: number) {
      // super() 缺失
    }
  }
  ```
- **预期结果**: 编译错误，提示必须调用 super()

---

## 4. 字段测试

### 4.1 显式类型字段声明
- **测试场景**: 声明带显式类型的字段
- **测试用例**:
  ```typescript
  class Example {
    field1: string
    field2: number
    field3: boolean

    constructor() {
      this.field1 = "test"
      this.field2 = 42
      this.field3 = true
    }
  }
  ```
- **预期结果**: 显式类型字段声明成功

### 4.2 带初始化器的字段
- **测试场景**: 声明带初始化器的字段
- **测试用例**:
  ```typescript
  class Example {
    field1: string = "default"
    field2: number = 42
    field3: boolean = true
  }

  let obj: Example = new Example()
  ```
- **预期结果**: 字段使用默认值初始化

### 4.3 Readonly 字段
- **测试场景**: 声明ari readonly 字段
- **测试用例**:
  ```typescript
  class Example {
    readonly field: string = "immutable"
  }

  let obj: Example = new Example()
  // obj.field = "new"  // 应该编译错误
  ```
- **预期结果**: readonly 字段不可修改

### 4.4 Static 字段
- **测试场景**: 声明 static 字段
- **测试用例**:
  ```typescript
  class Example {
    static counter: number = 0
  }

  Example.counter++
  let count: number = Example.counter
  ```
- **预期结果**: static 字段属于类

### 4.5 字段初始化顺序
- **测试场景**: 验证字段初始化顺序
- **测试用例**:
  ```typescript
  class Order {
    a: int = 1      // 1st
    b: int = 2      // 2nd

    constructor() {
      console.log(this.a, this.b)  // 3rd: 1, 2
    }
  }

  let obj: Order = new Order()
  ```
- **预期结果**: 初始化顺序为：默认值 → 字段初始化器 → 构造函数体

### 4.6 字段未初始化（应该编译错误）
- **测试场景**: 字段未初始化
- **测试用例**:
  ```typescript
  class Example {
    field: string  // 未初始化

    constructor() {
      // field 未在构造函数中初始化
    }
  }
  ```
- **预期结果**: 编译错误，字段必须初始化

### 4.7 字段访问控制
- **测试场景**: 测试不同访问修饰符的字段访问
- **测试用例**:
  ```typescript
  class Example {
    public pub: string = "public"
    private priv: string = "private"
    protected prot: string = "protected"
  }

  let obj: Example = new Example()
  let x: string = obj.pub
  // let y: string = obj.priv   // 应该编译错误
  // let z: string = obj.prot   // 应该编译错误
  ```
- **预期结果**: 访问控制正确生效

---

## 5. 方法测试

### 5.1 实例方法
- **测试场景**: 定义实例方法
- **测试用例**:
  ```typescript
  class Calculator {
    public add(a: number, b: number): number {
      return a + b
    }
  }

  let calc: Calculator = new Calculator()
  let result: number = calc.add(10, 5)
  ```
- **预期结果**: 实例方法正常调用

### 5.2 Static 方法
- **测试场景**: 定义 static 方法
- **测试用例**:
  ```typescript
  class MathUtil {
    public static square(n: number): number {
      return n * n
    }
  }

  let result: number = MathUtil.square(5)  // 25
  ```
- **预期结果**: static 方法通过类调用

### 5.3 返回 this 的方法（链式调用）
- **测试场景**: 方法返回 this 实现链式调用
- **测试用例**:
  ```typescript
  class Builder {
    private name: string = ""
    private age: number = 0

    public setName(name: string): this {
      this.name = name
      return this
    }

    public setAge(age: number): this {
      this.age = age
      return this
    }

    public build(): string {
      return `${this.name}, ${this.age}`
    }
  }

  let result: string = new Builder()
    .setName("Alice")
    .setAge(30)
    .build()
  ```
- **预期结果**: 链式调用成功

### 5.4 方法重载
- **测试场景**: 定义重载方法
- **测试用例**:
  ```typescript
  class Greeter {
    greet(name: string): string
    greet(names: string[]): string
    greet(nameOrNames: string | string[]): string {
      if (typeof nameOrNames === "string") {
        return `Hello, ${nameOrNames}!`
      }
      return `Hello, ${nameOrNames.join(", ")}!`
    }
  }

  let g: Greeter = new Greeter()
  let r1: string = g.greet("Alice")
  let r2: string = g.greet(["Alice", "Bob"])
  ```
- **预期结果**: 重载方法根据参数类型正确调用

### 5.5 方法访问控制
- **测试场景**: 测试不同访问修饰符的方法访问
- **测试用例**:
  ```typescript
  class Example {
    public pubMethod(): string {
      return this.privMethod()  // 内部可调用 private
    }

    private privMethod(): string {
      return "private"
    }

    protected protMethod(): string {
      return "protected"
    }
  }

  class Child extends Example {
    public callProtected(): string {
      return this.protMethod()  // 子类可调用 protected
    }
  }

  let obj: Example = new Example()
  let x: string = obj.pubMethod()
  // let y: string = obj.privMethod()  // 应该编译错误
  // let z: string = obj.protMethod()  // 应该编译错误
  ```
- **预期结果**: 方法访问控制正确生效

### 5.6 Void 返回类型方法
- **测试场景**: 定义 void 返回类型方法
- **测试用例**:
  ```typescript
  class Logger {
    public log(message: string): void {
      console.log(message)
    }
  }

  let logger: Logger = new Logger()
  logger.log("test")
  ```
- **预期结果**: void 方法正常执行

---

## 6. 继承测试

### 6.1 基本继承
- **测试场景**: 子类继承父类
- **测试用例**:
  ```typescript
  class Animal {
    constructor(protected name: string) {}

    public speak(): string {
      return `${this.name} makes a sound`
    }
  }

  class Dog extends Animal {
    constructor(name: string) {
      super(name)
    }
  }

  let dog: Dog = new Dog("Buddy")
  let sound: string = dog.speak()
  ```
- **预期结果**: 子类继承父类成员

### 6.2 方法覆盖
- **测试场景**: 子类覆盖父类方法
- **测试用例**:
  ```typescript
  class Animal {
    constructor(protected name: string) {}

    public speak(): string {
      return `${this.name} makes a sound`
    }
  }

  class Dog extends Animal {
    constructor(name: string) {
      super(name)
    }

    public speak(): string {
      return `${this.name} barks`  // 覆盖
    }
  }

  let dog: Dog = new Dog("Buddy")
  let sound: string = dog.speak()  // "Buddy barks"
  ```
- **预期结果**: 子类方法覆盖父类方法

### 6.3 使用 override 关键字
- **测试场景**: 使用 override 关键字明确覆盖
- **测试用例**:
  ```typescript
  class Parent {
    public method(): string {
      return "parent"
    }
  }

  class Child extends Parent {
    public override method(): string {
      return super.method() + " overridden"
    }
  }

  let obj: Child = new Child()
  let result: string = obj.method()  // "parent overridden"
  ```
- **预期结果**: override 关键字正确使用

### 6.4 使用 super 调用父类方法
- **测试场景**: 子类方法中调用父类方法
- **测试用例**:
  ```typescript
  class Parent {
    public method(): string {
      return "parent"
    }
  }

  class Child extends Parent {
    public override method(): string {
      return super.method() + " + child"
    }
  }

  let obj: Child = new Child()
  let result: string = obj.method()  // "parent + child"
  ```
- **预期结果**: super 正确调用父类方法

### 6.5 访问父类 protected 成员
- **测试场景**: 子类访问父类 protected 成员
- **测试用例**:
  ```typescript
  class Parent {
    protected value: number = 10
  }

  class Child extends Parent {
    public getValue(): number {
      return this.value  // 可访问父类 protected 成员
    }
  }

  let obj: Child = new Child()
  let value: number = obj.getValue()
  ```
- **预期结果**: 子类可访问父类 protected 成员

### 6.6 不支持多重继承（应该编译错误）
- **测试场景**: 尝试多重继承
- **测试用例**:
  ```typescript
  class A {}
  class B {}

  // 应该编译错误：不支持多重继承
  // class C extends A, B {}
  ```
- **预期结果**: 编译错误，类不支持多重继承

---

## 7. 抽象类测试

### 7.1 抽象类声明
- **测试场景**: 声明抽象类
- **测试用例**:
  ```typescript
  abstract class Shape {
    abstract area(): number  // 抽象方法

    public describe(): string {
      return `Area: ${this.area()}`
    }
  }
  ```
- **预期结果**: 抽象类声明成功

### 7.2 抽象方法
- **测试场景**: 定义抽象方法
- **测试用例**:
  ```typescript
  abstract class Shape {
    abstract area(): number
    abstract perimeter(): number
  }
  ```
- **预期结果**: 抽象方法声明成功

### 7.3 实现抽象类
- **测试场景**: 子类实现抽象类
- **测试用例**:
  ```typescript
  abstract class Shape {
    abstract area(): number

    public describe(): string {
      return `Area: ${this.area()}`
    }
  }

  class Circle extends Shape {
    constructor(private radius: number) {
      super()
    }

    public area(): number {
      return Math.PI * this.radius * this.radius
    }
  }

  let circle: Circle = new Circle(5)
  let desc: string = circle.describe()
  ```
- **预期结果**: 子类实现抽象方法成功

### 7.4 抽象类不能实例化（应该编译错误）
- **测试场景**: 尝试实例化抽象类
- **测试用例**:
  ```typescript
  abstract class Shape {
    abstract area(): number
  }

  // 应该编译错误：抽象类不能实例化
  // let shape: Shape = new Shape()
  ```
- **预期结果**: 编译错误，抽象类不能实例化

### 7.5 子类未实现所有抽象方法（应该编译错误）
- **测试场景**: 子类未实现所有抽象方法
- **测试用例**:
  ```typescript
  abstract class Shape {
    abstract area(): number
    abstract perimeter(): number
  }

  // 应该编译错误：未实现 perimeter 方法
  class IncompleteShape extends Shape {
    public area(): number {
      return 0
    }
  }
  ```
- **预期结果**: 编译错误，必须实现所有抽象方法

### 7.6 抽象类中的具体方法
- **测试场景**: 抽象类中定义具体方法
- **测试用例**:
  ```typescript
  abstract class Shape {
    abstract area(): number

    public describe(): string {
      return `Area: ${this.area()}`
    }
  }

  class Circle extends Shape {
    constructor(private radius: number) {
      super()
    }

    public area(): number {
      return Math.PI * this.radius * this.radius
    }
  }

  let circle: Circle = new Circle(5)
  let desc: string = circle.describe()  // 可调用具体方法
  ```
- **预期结果**: 抽象类中的具体方法可被子类继承使用

---

## 8. 静态成员测试

### 8.1 Static 字段
- **测试场景**: 定义和使用 static 字段
- **测试用例**:
  ```typescript
  class Counter {
    static count: number = 0
  }

  Counter.count++
  Counter.count++
  let value: number = Counter.count  // 2
  ```
- **预期结果**: static 字段在所有实例间共享

### 8.2 Static 方法
- **测试场景**: 定义和使用 static 方法
- **测试用例**:
  ```typescript
  class MathUtil {
    public static square(n: number): number {
      return n * n
    }

    public static cube(n: number): number {
      return n * n * n
    }
  }

  let sq: number = MathUtil.square(5)  // 25
  let cb: number = MathUtil.cube(3)    // 27
  ```
- **预期结果**: static 方法通过类调用

### 8.3 Static 成员访问控制
- **测试场景**: private static 成员
- **测试用例**:
  ```typescript
  class Counter {
    private static count: number = 0

    public static increment(): void {
      Counter.count++
    }

    public static getCount(): number {
      return Counter.count
    }
  }

  Counter.increment()
  Counter.increment()
  // Counter.count  // 应该编译错误：外部不可访问
  let value: number = Counter.getCount()  // 2
  ```
- **预期结果**: private static 成员仅类内部可访问

### 8.4 Static 成员不被继承
- **测试场景**: 验证 static 成员不被继承
- **测试用例**:
  ```typescript
  class Parent {
    static staticField: string = "parent"
  }

  class Child extends Parent {
    // staticField 不被继承
  }

  let x: string = Parent.staticField
  // let y: string = Child.staticField  // 应该编译错误
  ```
- **预期结果**: static 成员不被继承

### 8.5 Static 初始化块
- **测试场景**: 使用 static 初始化块
- **测试用例**:
  ```typescript
  class Example {
    static field: number = 0

    static {
      Example.field = 10
      console.log("Class loaded")
    }
  }

  // 首次使用类时执行 static 初始化块
  let x: number = Example.field  // 10
  ```
- **预期结果**: static 初始化块在类加载时执行

---

## 9. Getter 和 Setter 测试

### 9.1 基本 Getter 和 Setter
- **测试场景**: 定义 getter 和 setter
- **测试用例**:
  ```typescript
  class Person {
    private _name: string = ""

    get name(): string {
      return this._name
    }

    set name(value: string) {
      this._name = value
    }
  }

  let p: Person = new Person()
  p.name = "Alice"  // setter
  let n: string = p.name  // getter
  ```
- **预期结果**: getter 和 setter 正常工作

### 9.2 Setter 验证
- **测试场景**: setter 中添加验证逻辑
- **测试用例**:
  ```typescript
  class Person {
    private _name: string = ""

    get name(): string {
      return this._name
    }

    set name(value: string) {
      if (value.length > 0) {
        this._name = value
      }
    }
  }

  let p: Person = new Person()
  p.name = "Alice"
  p.name = ""  // 被忽略
  ```
- **预期结果**: setter 验证逻辑生效

### 9.3 Readonly 属性（只有 getter）
- **测试场景**: 只定义 getter
- **测试用例**:
  ```typescript
  class Circle {
    constructor(private _radius: number) {}

    get radius(): number {
      return this._radius
    }

    get area(): number {
      return Math.PI * this._radius * this._radius
    }
  }

  let c: Circle = new Circle(5)
  let r: number = c.radius
  let a: number = c.area
  // c.radius = 10  // 应该编译错误：没有 setter
  ```
- **预期结果**: 只有 getter 的属性只读

### 9.4 计算属性
- **测试场景**: getter 返回计算值
- **测试用例**:
  ```typescript
  class Rectangle {
    constructor(private width: number, private height: number) {}

    get area(): number {
      return this.width * this.height
    }

    get perimeter(): number {
      return 2 * (this.width + this.height)
    }
  }

  let rect: Rectangle = new Rectangle(10, 20)
  let area: number = rect.area
  let perimeter: number = rect.perimeter
  ```
- **预期结果**: 计算属性正确计算

### 9.5 Getter 和 Setter 访问控制
- **测试场景**: getter/setter 使用访问修饰符
- **测试用例**:
  ```typescript
  class Example {
    private _value: number = 0

    public get value(): number {
      return this._value
    }

    private set value(v: number) {
      this._value = v
    }

    public updateValue(v: number): void {
      this.value = v  // 内部可调用 private setter
    }
  }

  let obj: Example = new Example()
  let x: number = obj.value  // 可调用 public getter
  // obj.value = 10  // 应该编译错误：setter 是 private
  obj.updateValue(10)  // 通过方法间接调用
  ```
- **预期结果**: getter/setter 访问控制生效

---

## 10. 初始化块测试

### 10.1 实例初始化块
- **测试场景**: 使用实例初始化块
- **测试用例**:
  ```typescript
  class Example {
    private field: string

    {
      this.field = "initialized"
      console.log("Instance created")
    }
  }

  let obj: Example = new Example()
  ```
- **预期结果**: 实例初始化块在构造函数前执行

### 10.2 Static 初始化块
- **测试场景**: 使用 static 初始化块
- **测试用例**:
  ```typescript
  class Example {
    static field: number = 0

    static {
      Example.field = 10
      console.log("Class loaded")
    }
  }

  let x: number = Example.field  // 10
  ```
- **预期结果**: static 初始化块在类加载时执行

### 10.3 初始化块执行顺序
- **测试场景**: 验证初始化块执行顺序
- **测试用例**:
  ```typescript
  class Order {
    static {
      console.log("1. Static init block")
    }

    field: number = 0

    {
      console.log("2. Instance init block")
    }

    constructor() {
      console.log("3. Constructor")
    }
  }

  let obj: Order = new Order()
  ```
- **预期结果**: 执行顺序为：static 初始化块 → 字段初始化器 → 实例初始化块 → 构造函数

---

## 11. 边界情况测试

### 11.1 空类
- **测试场景**: 定义空类
- **测试用例**:
  ```typescript
  class Empty {}
  let obj: Empty = new Empty()
  ```
- **预期结果**: 空类可以实例化

### 11.2 循环继承（应该编译错误）
- **测试场景**: 类循环继承
- **测试用例**:
  ```typescript
  // 应该编译错误：循环继承
  class A extends B {}
  class B extends A {}
  ```
- **预期结果**: 编译错误，循环继承

### 11.3 大量继承层次
- **测试场景**: 深层继承链
- **测试用例**:
  ```typescript
  class A {}
  class B extends A {}
  class C extends B {}
  class D extends C {}
  class E extends D {}

  let obj: E = new E()
  ```
- **预期结果**: 深层继承链正常工作

### 11.4 方法签名冲突
- **测试场景**: 子类方法与父类方法签名不同
- **测试用例**:
  ```typescript
  class Parent {
    public method(x: number): string {
      return "parent"
    }
  }

  class Child extends Parent {
    // ⚠️ skill 文档未明确说明，待使用者自行确认
    public method(x: string): string {
      return "child"
    }
  }
  ```
- **预期结果**: 根据规范验证

### 11.5 字段遮蔽
- **测试场景**: 子类定义与父类同名的字段
- **测试用例**:
  ```typescript
  class Parent {
    protected value: number = 10
  }

  class Child extends Parent {
    protected value: number = 20  // 遮蔽父类字段

    public getValue(): number {
      return this.value  // 返回子类的 value
    }
  }

  let obj: Child = new Child()
  let v: number = obj.getValue()  // 20
  ```
- **预期结果**: 子类字段遮蔽父类字段

---

## 12. 错误处理测试

### 12.1 字段未初始化错误
- **测试场景**: 编译时检测未初始化的字段
- **预期结果**: 编译错误，提示字段必须初始化

### 12.2 缺少 super() 调用错误
- **测试场景**: 编译时检测缺少 super() 调用
- **预期结果**: 编译错误，提示必须调用 super()

### 12.3 抽象方法未实现错误
- **测试场景**: 编译时检测未实现的抽象方法
- **预期结果**: 编译错误，列出所有未实现的抽象方法

### 12.4 访问控制错误
- **测试场景**: 编译时检测非法访问
- **预期结果**: 编译错误，提示成员不可访问

### 12.5 Readonly 修改错误
- **测试场景**: 编译时检测修改 readonly 字段
- **预期结果**: 编译错误，提示 readonly 字段不可修改

### 12.6 抽象类实例化错误
- **测试场景**: 编译时检测抽象类实例化
- **预期结果**: 编译错误，提示抽象类不能实例化

---

## 13. 类型安全测试

### 13.1 类类型检查
- **测试场景**: 类类型变量赋值
- **测试用例**:
  ```typescript
  class Animal {
    name: string = "animal"
  }

  class Dog extends Animal {
    bark(): string {
      return "woof"
    }
  }

  let a: Animal = new Dog()  // 向上转换
  // let d: Dog = new Animal()  // 应该编译错误：向下转换
  ```
- **预期结果**: 类型检查正确

### 13.2 instanceof 运算符
- **测试场景**: 使用 instanceof 检查类型
- **测试用例**:
  ```typescript
  class Animal {}
  class Dog extends Animal {}

  let a: Animal = new Dog()

  if (a instanceof Dog) {
    let d: Dog = a as Dog  // 类型断言
  }
  ```
- **预期结果**: instanceof 正确判断类型

### 13.3 类作为类型
- **测试场景**: 使用类作为类型注解
- **测试用例**:
  ```typescript
  class Person {
    constructor(public name: string, public age: number) {}
  }

  function greet(p: Person): string {
    return `Hello, ${p.name}!`
  }

  let person: Person = new Person("Alice", 30)
  let msg: string = greet(person)
  ```
- **预期结果**: 类类型注解正确工作

---

## 测试优先级

### P0 - 核心功能（必须测试）
- 基本类声明
- 访问修饰符（public, private, protected, readonly, static）
- 构造函数（主构造函数、参数属性、super 调用）
- 字段声明和初始化
- 实例方法和 static 方法
- 继承和覆盖
- 抽象类和抽象方法

### P1 - 重要功能（应该测试）
- 重载构造函数
- 重载方法
- Getter 和 Setter
- 初始化块
- Static 成员
- 类型安全

### P2 - 边界情况（可以测试）
- 空类
- 循环继承
- 深层继承
- 字段遮蔽
- 方法签名冲突
- 大量成员

---

## 测试覆盖率目标

| 功能模块 | 覆盖率目标 |
|---------|-----------|
| 类声明 | 100% |
| 访问修饰符 | 100% |
| 构造函数 | 100% |
| 字段 | 100% |
| 方法 | 100% |
| 继承 | 100% |
| 抽象类 | 100% |
| 静态成员 | 100% |
| Getter/Setter | 100% |
| 初始化块 | 100% |
| 错误处理 | 90%+ |
| 边界情况 | 80%+ |

---

## 关键规则验证

### 规则 1: 构造函数要求
- **规则**: 如果显式定义构造函数，所有子类构造函数必须调用 `super()`
- **测试**: 见 3.5 和 3.6

### 规则 2: 字段初始化
- **规则**: 字段必须在使用前初始化（默认值、初始化器或构造函数）
- **测试**: 见 4.2, 4.6, 4.7

### 规则 3: 覆盖要求
- **规则**: 覆盖父类方法时使用 `override` 关键字
- **测试**: 见 6.3

### 规则 4: 抽象方法
- **规则**: 抽象类不能实例化；抽象方法必须由子类实现
- **测试**: 见 7.4, 7.5

### 规则 5: Static 继承
- **规则**: Static 成员不被继承；它们属于声明它们的类
- **测试**: 见 8.4

---

## 注意事项

1. **⚠️ 文档未明确说明的内容**：
   - 方法签名冲突处理
   - 字段遮蔽的详细行为
   - 深层继承的性能影响

2. **测试原则**：
   - 严格遵循 ArkTS 静态类型规范
   - 不假设 TypeScript 特性
   - 所有测试用例必须可编译（除非测试错误场景）
   - 验证所有关键规则

3. **测试工具**：
   - 使用 ArkTS 编译器进行编译测试
   - 使用运行时测试验证行为
   - 使用类型检查工具验证类型安全
   - 使用内存分析工具验证初始化顺序

4. **与接口的差异**：
   - 类可以实例化，接口不能
   - 类可以有构造函数，接口不能
   - 类不支持多重继承，接口支持
   - 类支持所有访问修饰符，接口只支持 public

# ArkTS Interface 测试设计脑图

## 1. 接口声明测试

### 1.1 基本接口声明
- **测试场景**: 声明空接口
- **测试用例**:
  ```typescript
  interface Empty {}
  ```
- **预期结果**: 编译通过，空接口声明成功

### 1.2 带属性的接口声明
- **测试场景**: 声明包含属性的接口
- **测试用例**:
  ```typescript
  interface Point {
    x: number
    y: number
  }
  ```
- **预期结果**: 编译通过，属性声明成功

### 1.3 带方法的接口声明
- **测试场景**: 声明包含方法的接口
- **测试用例**:
  ```typescript
  interface Drawable {
    draw(): void
  }
  ```
- **预期结果**: 编译通过，方法声明成功

### 1.4 混合属性和方法的接口声明
- **测试场景**: 声明同时包含属性和方法的接口
- **测试用例**:
  ```typescript
  interface Shape {
    id: number
    name: string
    area(): number
    perimeter(): number
  }
  ```
- **预期结果**: 编译通过，混合声明成功

---

## 2. 接口属性测试

### 2.1 普通属性
- **测试场景**: 定义普通可读写属性
- **测试用例**:
  ```typescript
  interface Point {
    x: number
    y: number
  }

  class MyPoint implements Point {
    x: number = 0
    y: number = 0
  }

  let p: MyPoint = new MyPoint()
  p.x = 10
  p.y = 20
  ```
- **预期结果**: 属性可正常读写

### 2.2 Readonly 属性
- **测试场景**: 定义只读属性
- **测试用例**:
  ```typescript
  interface Point {
    x: number
    y: number
    readonly name: string
  }

  class MyPoint implements Point {
    x: number = 0
    y: number = 0
    name: string = "origin"
  }

  let p: MyPoint = new MyPoint()
  // p.name = "new"  // 应该编译错误
  ```
- **预期结果**: readonly 属性只能读取，不能修改

### 2.3 不同类型属性
- **测试场景**: 定义各种类型的属性
- **测试用例**:
  ```typescript
  interface MixedTypes {
    num: number
    str: string
    bool: boolean
    arr: number[]
    obj: Object
  }
  ```
- **预期结果**: 各种类型属性声明成功

---

## 3. 接口方法测试

### 3.1 无返回值方法
- **测试场景**: 定义 void 返回类型的方法
- **测试用例**:
  ```typescript
  interface Logger {
    log(message: string): void
  }

  class ConsoleLogger implements Logger {
    log(message: string): void {
      console.log(message)
    }
  }
  ```
- **预期结果**: void 方法正常执行

### 3.2 有返回值方法
- **测试场景**: 定义有返回值的方法
- **测试用例**:
  ```typescript
  interface Calculator {
    add(a: number, b: number): number
    subtract(a: number, b: number): number
  }

  class SimpleCalculator implements Calculator {
    add(a: number, b: number): number {
      return a + b
    }

    subtract(a: number, b: number): number {
      return a - b
    }
  }
  ```
- **预期结果**: 方法返回值正确

### 3.3 多参数方法
- **测试场景**: 定义多参数方法
- **测试用例**:
  ```typescript
  interface MathOps {
    sum(a: number, b: number, c: number): number
  }

  class MyMath implements MathOps {
    sum(a: number, b: number, c: number): number {
      return a + b + c
    }
  }
  ```
- **预期结果**: 多参数方法正常工作

### 3.4 方法重载（如果支持）
- **测试场景**: 测试方法重载
- **测试用例**:
  ```typescript
  // ⚠️ skill 文档未明确说明，待使用者自行确认
  interface Overloaded {
    process(x: number): string
    process(x: string): number
  }
  ```
- **预期结果**: 根据规范验证

---

## 4. 实现接口测试

### 4.1 单接口实现
- **测试场景**: 类实现单个接口
- **测试用例**:
  ```typescript
  interface Drawable {
    draw(): void
  }

  class Circle implements Drawable {
    public draw(): void {
      console.log("Drawing circle")
    }
  }

  let shape: Drawable = new Circle()
  shape.draw()
  ```
- **预期结果**: 单接口实现成功，方法正常调用

### 4.2 多接口实现
- **测试场景**: 类实现多个接口
- **测试用例**:
  ```typescript
  interface Readable {
    read(): string
  }

  interface Writable {
    write(data: string): void
  }

  class File implements Readable, Writable {
    private content: string = ""

    public read(): string {
      return this.content
    }

    public write(data: string): void {
      this.content = data
    }
  }

  let file: File = new File()
  file.write("hello")
  let data: string = file.read()
  ```
- **预期结果**: 多接口实现成功，所有接口方法可用

### 4.3 完整实现
- **测试场景**: 类完整实现接口所有成员
- **测试用例**:
  ```typescript
  interface Shape {
    name: string
    area(): number
  }

  class Rectangle implements Shape {
    name: string = "rectangle"
    width: number = 10
    height: number = 20

    area(): number {
      return this.width * this.height
    }
  }
  ```
- **预期结果**: 完整实现成功

### 4.4 不完整实现（应该编译错误）
- **测试场景**: 类未实现接口所有成员
- **测试用例**:
  ```typescript
  interface Shape {
    name: string
    area(): number
  }

  // 应该编译错误：缺少 name 属性
  class IncompleteShape implements Shape {
    area(): number {
      return 0
    }
  }
  ```
- **预期结果**: 编译错误，提示缺少成员

### 4.5 类型不匹配实现（应该编译错误）
- **测试场景**: 实现成员类型与接口不匹配
- **测试用例**:
  ```typescript
  interface Shape {
    name: string
  }

  // 应该编译错误：name 类型不匹配
  class WrongShape implements Shape {
    name: number = 123  // 应该是 string
  }
  ```
- **预期结果**: 编译错误，类型不匹配

---

## 5. 接口继承测试

### 5.1 单继承
- **测试场景**: 接口继承单个接口
- **测试用例**:
  ```typescript
  interface Shape {
    area(): number
  }

  interface ColoredShape extends Shape {
    color: string
  }

  class Circle implements ColoredShape {
    color: string = "red"

    area(): number {
      return Math.PI * 10 * 10
    }
  }
  ```
- **预期结果**: 单继承成功，需要实现所有父接口成员

### 5.2 多重继承
- **测试场景**: 接口继承多个接口
- **测试用例**:
  ```typescript
  interface A {
    methodA(): void
  }

  interface B {
    methodB(): void
  }

  interface C extends A, B {
    methodC(): void
  }

  class MyClass implements C {
    methodA(): void {
      console.log("A")
    }

    methodB(): void {
      console.log("B")
    }

    methodC(): void {
      console.log("C")
    }
  }
  ```
- **预期结果**: 多重继承成功，需要实现所有父接口成员

### 5.3 继承链
- **测试场景**: 接口继承链
- **测试用例**:
  ```typescript
  interface Base {
    baseMethod(): void
  }

  interface Middle extends Base {
    middleMethod(): void
  }

  interface Derived extends Middle {
    derivedMethod(): void
  }

  class Implementation implements Derived {
    baseMethod(): void {}
    middleMethod(): void {}
    derivedMethod(): void {}
  }
  ```
- **预期结果**: 继承链成功，需要实现所有层级成员

### 5.4 继承冲突（如果存在）
- **测试场景**: 多重继承中的成员冲突
- **测试用例**:
  ```typescript
  interface A {
    name: string
  }

  interface B {
    name: number  // 类型冲突
  }

  // ⚠️ skill 文档未明确说明，待使用者自行确认
  interface C extends A, B {
    // 如何处理 name 冲突？
  }
  ```
- **预期结果**: 根据规范验证

---

## 6. 默认访问权限测试

### 6.1 接口成员默认为 public
- **测试场景**: 验证接口成员默认为 public
- **测试用例**:
  ```typescript
  interface DefaultAccess {
    prop: number
    method(): void
  }

  class Impl implements DefaultAccess {
    prop: number = 10
    method(): void {}
  }

  let obj: Impl = new Impl()
  let x: number = obj.prop  // 可以访问
  obj.method()              // 可以调用
  ```
- **预期结果**: 成员默认 public，可正常访问

### 6.2 不支持 private/protected（应该编译错误）
- **测试场景**: 尝试在接口中使用 private/protected
- **测试用例**:
  ```typescript
  // 应该编译错误：接口不支持访问修饰符
  interface WithPrivate {
    private prop: number  // 不支持
  }

  // 应该编译错误：接口不支持访问修饰符
  interface WithProtected {
    protected method(): void  // 不支持
  }
  ```
- **预期结果**: 编译错误，接口只支持 public

---

## 7. 可选属性测试

### 7.1 可选属性定义
- **测试场景**: 定义可选属性
- **测试用例**:
  ```typescript
  interface Config {
    required: string
    optional?: number
  }
  ```
- **预期结果**: 可选属性声明成功

### 7.2 可选属性使用
- **测试场景**: 使用可选属性
- **测试用例**:
  ```typescript
  interface Config {
    required: string
    optional?: number
  }

  function useConfig(config: Config): void {
    console.log(config.required)
    if (config.optional !== undefined) {
      console.log(config.optional)
    }
  }

  let cfg1: Config = { required: "test" }
  let cfg2: Config = { required: "test", optional: 42 }

  useConfig(cfg1)
  useConfig(cfg2)
  ```
- **预期结果**: 可选属性可以省略，使用时需检查

### 7.3 可只读属性同时使用
- **测试场景**: 可选和 readonly 组合
- **测试用例**:
  ```typescript
  interface Mixed {
    required: string
    readonly optional?: number
  }

  class Impl implements Mixed {
    required: string = "test"
    optional?: number = 42
  }
  ```
- **预期结果**: 可选 readonly 属性正常工作

---

## 8. 与类的关键差异测试

### 8.1 接口不能实例化
- **测试场景**: 尝试实例化接口
- **测试用例**:
  ```typescript
  interface MyInterface {
    method(): void
  }

  // 应该编译错误：接口不能实例化
  // let obj: MyInterface = new MyInterface()
  ```
- **预期结果**: 编译错误，接口不能实例化

### 8.2 接口不能包含实现
- **测试场景**: 接口中不能包含方法实现
- **测试用例**:
  ```typescript
  // 应该编译错误：接口不能包含实现
  interface WithImplementation {
    method(): void {
      console.log("implementation")  // 不允许
    }
  }
  ```
- **预期结果**: 编译错误，接口只能声明

### 8.3 接口支持多重继承
- **测试场景**: 验证接口支持多重继承
- **测试用例**:
  ```typescript
  interface A { a(): void }
  interface B { b(): void }
  interface C extends A, B { c(): void }

  class Impl implements C {
    a(): void {}
    b(): void {}
    c(): void {}
  }
  ```
- **预期结果**: 接口多重继承成功

### 8.4 类不支持多重继承
- **测试场景**: 验证类不支持多重继承
- **测试用例**:
  ```typescript
  class A {}
  class B {}

  // 应该编译错误：类不支持多重继承
  // class C extends A, B {}
  ```
- **预期结果**: 编译错误，类不支持多重继承

### 8.5 接口没有构造函数
- **测试场景**: 接口中不能定义构造函数
- **测试用例**:
  ```typescript
  // 应该编译错误：接口不能有构造函数
  interface WithConstructor {
    constructor(name: string)  // 不允许
  }
  ```
- **预期结果**: 编译错误，接口不能有构造函数

---

## 9. 结构化类型测试

### 9.1 显式 implements 要求
- **测试场景**: 类必须显式声明 implements
- **测试用例**:
  ```typescript
  interface Named {
    name: string
  }

  class Person {
    constructor(public name: string) {}
  }

  // 即使 Person 有 name 属性，也不能直接赋值给 Named
  // let named: Named = new Person("John")  // 应该编译错误

  // 必须显式 implements
  class Employee implements Named {
    name: string = "John"
  }

  let emp: Named = new Employee()  // 正确
  ```
- **预期结果**: 必须显式 implements，不能隐式赋值

### 9.2 接口类型检查
- **测试场景**: 接口类型变量赋值
- **测试用例**:
  ```typescript
  interface Point {
    x: number
    y: number
  }

  class MyPoint implements Point {
    x: number = 0
    y: number = 0
  }

  let p1: Point = new MyPoint()
  let p2: MyPoint = new MyPoint()
  // let p3: MyPoint = p1  // 应该编译错误，不能向下转换
  ```
- **预期结果**: 类型检查正确

---

## 10. 边界情况测试

### 10.1 空接口实现
- **测试场景**: 实现空接口
- **测试用例**:
  ```typescript
  interface Empty {}

  class MyClass implements Empty {
    // 可以有任何成员
    value: number = 10
  }
  ```
- **预期结果**: 空接口可以成功实现

### 10.2 循环继承（应该编译错误）
- **测试场景**: 接口循环继承
- **测试用例**:
  ```typescript
  // 应该编译错误：循环继承
  interface A extends B {}
  interface B extends A {}
  ```
- **预期结果**: 编译错误，循环继承

### 10.3 接口成员命名冲突
- **测试场景**: 同名属性和方法
- **测试用例**:
  ```typescript
  // ⚠️ skill 文档未明确说明，待使用者自行确认
  interface Conflict {
    name: string
    name(): string  // 属性和方法同名
  }
  ```
- **预期结果**: 根据规范验证

### 10.4 大量接口实现
- **测试场景**: 类实现大量接口
- **测试用例**:
  ```typescript
  interface I1 { m1(): void }
  interface I2 { m2(): void }
  interface I3 { m3(): void }
  interface I4 { m4(): void }
  interface I5 { m5(): void }

  class MultiImpl implements I1, I2, I3, I4, I5 {
    m1(): void {}
    m2(): void {}
    m3(): void {}
    m4(): void {}
    m5(): void {}
  }
  ```
- **预期结果**: 大量接口实现成功

---

## 11. 泛型接口测试（如果支持）

### 11.1 泛型接口声明
- **测试场景**: 声明泛型接口
- **测试用例**:
  ```typescript
  // ⚠️ skill 文档未明确说明，待使用者自行确认
  interface Container<T> {
    value: T
    get(): T
    set(v: T): void
  }
  ```
- **预期结果**: 根据规范验证

### 11.2 泛型接口实现
- **测试场景**: 实现泛型接口
- **测试用例**:
  ```typescript
  // ⚠️ skill 文档未明确说明，待使用者自行确认
  interface Container<T> {
    value: T
    get(): T
  }

  class StringContainer implements Container<string> {
    value: string = ""
    get(): string {
      return this.value
    }
  }
  ```
- **预期结果**: 根据规范验证

---

## 12. 错误处理测试

### 12.1 缺少实现成员
- **测试场景**: 编译时检测缺少的成员
- **预期结果**: 编译错误，列出所有缺少的成员

### 12.2 类型不匹配
- **测试场景**: 编译时检测类型不匹配
- **预期结果**: 编译错误，显示期望类型和实际类型

### 12.3 访问修饰符错误
- **测试场景**: 接口中使用非法访问修饰符
- **预期结果**: 编译错误，提示接口只支持 public

### 12.4 构造函数错误
- **测试场景**: 接口中定义构造函数
- **预期结果**: 编译错误，接口不能有构造函数

---

## 测试优先级

### P0 - 核心功能（必须测试）
- 基本接口声明
- 接口属性和方法
- 单接口实现
- 接口继承
- 可选属性

### P1 - 重要功能（应该测试）
- 多接口实现
- 多重继承
- 默认访问权限
- 与类的差异

### P2 - 边界情况（可以测试）
- 空接口
- 大量接口实现
- 泛型接口（如果支持）
- 边界和错误情况

---

## 测试覆盖率目标

| 功能模块 | 覆盖率目标 |
|---------|-----------|
| 接口声明 | 100% |
| 接口属性 | 100% |
| 接口方法 | 100% |
| 实现接口 | 100% |
| 接口继承 | 100% |
| 可选属性 | 100% |
| 错误处理 | 90%+ |
| 边界情况 | 80%+ |

---

## 注意事项

1. **⚠️ 文档未明确说明的内容**：
   - 方法重载
   - 泛型接口
   - 继承冲突处理
   - 属性和方法同名冲突

2. **测试原则**：
   - 严格遵循 ArkTS 静态类型规范
   - 不假设 TypeScript 特性
   - 所有测试用例必须可编译（除非测试错误场景）

3. **测试工具**：
   - 使用 ArkTS 编译器进行编译测试
   - 使用运行时测试验证行为
   - 使用类型检查工具验证类型安全

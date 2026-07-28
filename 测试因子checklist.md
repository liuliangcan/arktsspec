
# 所有场景必须正交的因子
### 局部/全局书写。 
- 由于smart cast的存在，局部和全局写的代码表现可能不一致，需要全部用例场景组合这个因子 
- 建议至少覆盖：
  - 顶层变量/常量
  - 函数体内局部变量
  - class method 内局部变量
  - namespace 内变量/函数
  - 作为参数传入、作为返回值返回、作为字段读取后再使用

### 静态声明类型/运行时实际类型
- 已发现 overload resolution、field override 等场景会受“变量声明类型”和“实际对象类型”影响，需要对涉及继承、接口、重载、重写、字段访问的用例统一组合。
- 组合场景包括但不限于：
  - `let x: Base = new Base()`
  - `let x: Base = new Derived()`
  - `let x: Derived = new Derived()`
  - 通过函数参数获得 `Base`
  - 通过函数返回值获得 `Base`
  - 通过字段/数组/泛型容器取出 `Base`
  - 经过重新赋值后再调用成员

### 联合类型
- 由于联合类型是动态语言ts继承而来，对静态的适配缺乏经验，需要重点验证。
- 包括但不限于 继承、重写、传参、模板、重载 场景下的
- 其中组合场景包括但不限于
  - 子类型是父类型其中一种
  - 子类型和父类型相同
  - 子类型是父类型的子集联合
  - 子类型新增一种类型（超出）
  - 完全无关类型
  - 父/子类型包含undefined/null
  - 联合类型中包含 class/interface/function/tuple/enum
  - 联合类型作为泛型实参、泛型约束、函数重载参数、返回值

### nullish 因子
- `null`、`undefined`、`void`、`T | null`、`T | undefined`、`T | null | undefined` 需要作为高频组合因子。
- 重点组合：
  - 赋值、传参、返回值、字段初始化
  - overload resolution
  - generic type argument / constraint / default type argument
  - smart cast / instanceof / equality check 后的收窄
  - `Any`、`Object`、`NonNullable<T>`、联合类型归一化


# 需要重点组合的因子
### overload / override / dynamic dispatch
- 已发现父类静态类型调用父类泛型方法时可能错误分派到子类 overload/override，需要重点组合。
- 组合场景包括但不限于：
  - 父类/子类同名方法，参数分别为 `Object`、具体 class、interface、union、nullish、泛型参数
  - generic overload 与 non-generic overload 同时存在
  - 父类声明 overload，子类新增同名 overload
  - 子类 override 父类方法，同时存在 overload set
  - receiver 的声明类型为父类、接口、联合类型、泛型参数
  - receiver 来源为直接变量、参数、返回值、字段、数组元素、类型转换结果
  - overload 顺序：宽类型在前、窄类型在前、等价签名、不可达 overload

### static 成员继承边界
- 已发现子类 static 调用/overload set 可能错误回退到父类 static 成员，需要单独作为重点因子。
- 组合场景包括但不限于：
  - 子类声明同名 static 方法但签名不匹配
  - 子类声明部分 overload，父类声明另一部分 overload
  - static field / static method / static getter / static setter
  - 通过类名、子类名、类型别名、namespace re-export 后访问
  - static 成员与 instance 成员同名
  - static `$_instantiate` 是否被子类继承或参与 callable 判断

### 字段覆盖/同名成员
- 已发现子类同名同类型 field 覆盖父类 field 后，通过父类类型访问结果异常，需要覆盖字段访问路径。
- 组合场景包括但不限于：
  - 同名同类型 field、同名不同类型 field
  - 父类 field / 子类 getter，父类 getter / 子类 field
  - public/protected/private 访问级别
  - 通过父类引用、接口引用、泛型约束引用访问
  - 构造器初始化顺序、字段默认值、赋值后再读
  - 多级继承中祖先/父类/子类重复声明同名字段

### 泛型约束、默认类型参数、显式类型实参
- 已发现方法默认类型参数和显式方法类型实参约束判断存在异常，需要加强组合。
- 组合场景包括但不限于：
  - class 级类型参数与 method 级类型参数同名/不同名
  - method 类型参数无推断源时使用默认值
  - 默认类型参数依赖外层类型参数
  - 显式类型实参刚好满足约束、是约束子类型、是约束父类型、无关类型
  - 泛型约束为 class/interface/union/nullish/`Any`/`Object`
  - 泛型方法参与 overload resolution
  - 泛型类型擦除后的等价签名冲突

### `Any`、`Object`、`NonNullable<T>`
- 已发现 `NonNullable<Any>` 对 `null`/`undefined` 的处理存在疑点，需要作为类型系统重点组合。
- 组合场景包括但不限于：
  - `Any` 赋给具体类型、具体类型赋给 `Any`
  - `Any` 与 `Object`、class、interface、union、tuple、function 的 assignability
  - `Any | null`、`Any | undefined`、`NonNullable<Any>`
  - 对 `Any` 做成员访问、方法调用、cast、instanceof、equality check
  - `Any` 作为泛型约束、泛型实参、返回值、字段类型

### tuple / array / instanceof
- 已发现 tuple `instanceof` 运行期可能只检查形状不检查元素类型，需要重点组合编译期与运行期一致性。
- 组合场景包括但不限于：
  - tuple 长度相同但元素类型不同
  - tuple 前缀关系：短 tuple / 长 tuple
  - tuple 元素为 class/interface/union/nullish/primitive
  - tuple 与 array、FixedArray、ResizableArray 的 assignability 和 instanceof
  - instanceof 后 smart cast 是否正确收窄
  - compile-pass 预期与 runtime 断言成对覆盖

### enum 边界
- 已发现 int seed 后隐式后继溢出未拒绝，需要覆盖 enum 初始化和运行时 API。
- 组合场景包括但不限于：
  - 隐式成员、显式 int seed、显式 string seed
  - int 最大/最小值附近的隐式后继
  - 重复值、反向索引、`getName`、`getValueOf`、`fromValue`
  - numeric enum 与数值上下文、比较、转换
  - string enum 与 `toString`
  - enum 作为 union 成员、泛型实参、overload 参数

### namespace / module / export 可见性
- 已发现 exported 实体引用 unexported 类型、`export type` 绑定值声明等检查缺失，需要重点覆盖。
- 组合场景包括但不限于：
  - exported class extends/implements unexported class/interface
  - exported interface extends unexported interface
  - exported function 参数/返回值使用 unexported 类型
  - exported field/getter/setter/method 使用 unexported 类型
  - type-only export 导出 value binding
  - re-export、export star、rename export、default export
  - nested namespace 中外层 export 与内层 member export 的组合

### ambient / declare
- 已发现 ambient 与普通 declaration 混用、ambient enum initializer 检查缺失，需要重点覆盖。
- 组合场景包括但不限于：
  - `.d.ets` 文件与普通 `.ets` 文件
  - 顶层 ambient declaration 与普通 declaration 混用
  - declare namespace / class / interface / function / const / enum
  - ambient enum 成员是否允许 initializer
  - ambient 中 public API 是否要求显式类型
  - ambient 声明与 import/export、namespace 嵌套组合

### experimental callable `$_invoke` / `$_instantiate`
- 已发现 factory 形态、optional factory、static 继承边界存在问题，需要集中覆盖。
- 组合场景包括但不限于：
  - `$_invoke` type call、显式调用、多签名、父子同名独立声明
  - `$_instantiate` 无参、有参、可选参数、默认参数
  - 第一参数是否为无参 factory function
  - 类有无无参构造器
  - optional factory 有默认实现/无默认实现
  - 父类声明 `$_instantiate`，子类不声明/重声明/重载
  - 父类声明 `$_invoke`，子类不声明/同名声明/不同签名声明
  - 子类候选集不得回退父类 `$_invoke` / `$_instantiate` 签名
  - `static override $_invoke` / `static override $_instantiate` 必须失败
  - 父类与子类分别采用 `$_invoke` / `$_instantiate` 的交叉组合
  - `new` 表达式与显式 `obj.$_instantiate()` 调用区分
  - 返回类型为当前类、子类、无关类型、primitive

# 需要常规组合的场景
### 基础类型与转换
- primitive 类型：`byte`、`short`、`int`、`long`、`float`、`double`、`boolean`、`char`、`string`。
- 需要覆盖：
  - widening / narrowing conversion
  - literal 与非 literal
  - 赋值上下文、参数上下文、返回值上下文、数组/tuple 元素上下文
  - 显式 cast 与隐式 conversion
  - 整数除法、浮点运算、比较、相等性

### 函数与参数
- 普通函数、方法、构造器、lambda、getter/setter。
- 需要覆盖：
  - 参数个数过多/过少
  - optional parameter、default parameter、rest-like 场景（如规范支持）
  - 返回类型显式/缺失
  - 参数类型显式/缺失
  - 函数作为值传递、作为字段、作为泛型实参

### class / interface 基础关系
- class extends、interface extends、class implements。
- 需要覆盖：
  - 单层继承、多层继承
  - interface 多继承
  - abstract / concrete 成员
  - override 合法性：参数、返回值、访问级别、static/instance
  - constructor 调用顺序、super 调用、字段初始化顺序

### 控制流与 smart cast
- 条件、循环、分支、异常处理都需要覆盖 smart cast 是否保持或失效。
- 需要覆盖：
  - `if` / `else`
  - `switch`
  - `while` / `for`
  - `try` / `catch` / `finally`
  - 早返回、throw、break、continue
  - 变量被重新赋值、被函数调用可能修改后 smart cast 是否失效

### 错误处理
- throw / catch / finally 与类型系统组合。
- 需要覆盖：
  - throw expression 类型
  - catch 参数类型
  - finally 中 return/throw 覆盖前序控制流
  - 异常类继承关系
  - async/await 中异常传播

### 并发与 async
- async/await、TaskPool、Worker 等场景按规范能力常规组合。
- 需要覆盖：
  - async 返回类型
  - await 表达式类型
  - 泛型 Promise/Task-like 类型
  - 闭包捕获局部变量
  - 模块边界、导出函数、类方法中的 async

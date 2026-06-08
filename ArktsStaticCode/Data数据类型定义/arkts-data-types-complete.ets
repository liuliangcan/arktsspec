/**
 * ArkTS 静态语言数据类型全集示例
 *
 * 严格遵循 ArkTS 静态语言规范
 * 可直接编译的完整类型示例代码
 *
 * ⚠️ 重要提示：
 * 1. ArkTS 不支持 TypeScript 小写 any 和 unknown；ArkTS 支持预定义大写 Any
 * 2. char 类型必须使用 c'...' 语法
 * 3. 整数字面量默认推断为 int，超出范围则推断为 long
 * 4. 不支持交集类型 (&)，使用接口继承代替
 * 5. 不支持内联对象类型 { ... }，必须使用 interface
 * 6. 不支持构造函数参数属性
 * 7. long 类型不能使用 n 后缀
 * 8. 枚举类型注解使用小写 number/string
 */

// ============================================================================
// 第一部分：预定义数值类型 (Predefined Numeric Types)
// ============================================================================

/**
 * 1. byte 类型 - 8位有符号整数
 * 范围: -128 到 127 (-2^7 到 2^7-1)
 * 大小: 8 bits
 */
let byteMin: byte = -128          // 最小值
let byteMax: byte = 127           // 最大值
let byteValue: byte = 42
let byteHex: byte = 0x7F          // 十六进制

/**
 * 2. short 类型 - 16位有符号整数
 * 范围: -32,768 到 32,767 (-2^15 到 2^15-1)
 * 大小: 16 bits
 */
let shortMin: short = -32768      // 最小值
let shortMax: short = 32767       // 最大值
let shortValue: short = 1000
let shortHex: short = 0x7FFF      // 十六进制

/**
 * 3. int 类型 - 32位有符号整数
 * 范围: -2,147,483,648 到 2,147,483,647 (-2^31 到 2^31-1)
 * 大小: 32 bits
 */
let intMin: int = -2147483648      // 最小值: 0x80000000
let intMax: int = 2147483647       // 最大值: 0x7FFFFFFF
let intValue: int = 42
let intHex: int = 0x7FFF_FFFF     // 十六进制
let intOctal: int = 0o755         // 八进制
let intBinary: int = 0b1010       // 二进制
let intWithUnderscore: int = 1_000_000  // 下划线分隔

/**
 * 4. long 类型 - 64位有符号整数
 * 范围: -9,223,372,036,854,775,808 到 9,223,372,036,854,775,807 (-2^63 到 2^63-1)
 * 大小: 64 bits
 * 当整数值超出 int 范围时，需要使用 long
 */
let longMin: long = -9223372036854775808   // 最小值: -2^63
let longMax: long = 9223372036854775807    // 最大值: 2^63 - 1
let longZero: long = 0
let longValue: long = 42

// 超出 int 范围的值需要 long
let longFromIntOverflow: long = 2147483648  // 2^31，超出 int 最大值
let longHex: long = 0x8000_0000            // 需要 long 类型

/**
 * 5. float 类型 - 32位 IEEE 754 浮点数
 * 范围: 约 ±3.4 × 10^38
 * 精度: 约 7 位有效数字
 * 注意: 必须使用 'f' 后缀表示 float 字面量
 */
let floatMin: float = 1.4e-45f             // 最小正数
let floatMax: float = 3.4028235e38f        // 最大值
let floatZero: float = 0.0f
let floatPi: float = 3.14159f
let floatE: float = 2.718f
let floatScientific: float = 1.5e10f
let floatNeg: float = -1.5f
// let floatInfinity: float = Infinity   // cte
// let floatNaN: float = NaN             // cte

/**
 * 6. double 类型 - 64位 IEEE 754 浮点数
 * 范围: 约 ±1.8 × 10^308
 * 精度: 约 15-17 位有效数字
 * 浮点数字面量默认为 double 类型
 */
let doubleMin: double = 4.9e-324                    // 最小正数
let doubleMax: double = 1.7976931348623157e308      // 最大值
let doubleZero: double = 0.0
let doublePi: double = 3.141592653589793
let doubleE: double = 2.718281828459045
let doubleScientific: double = 1.5e10
let doubleInfinity: double = Infinity
let doubleNegInfinity: double = -Infinity
let doubleNaN: double = NaN

/**
 * 7. number 类型 - double 的别名
 * ArkTS 中 number 是 double 的类型别名
 */
let numberValue: number = 42.5
let numberInt: number = 42
let numberPi: number = 3.14159

/**
 * 8. bigint 类型 - 任意精度整数
 * 用于表示超出 long 范围的超大整数
 * 使用 'n' 后缀表示 bigint 字面量
 */
let bigintSmall: bigint = 123n
let bigintLarge: bigint = 9999999999999999999999999999999999999999999n
let bigintNeg: bigint = -9999999999999999999999999999999999999999999n
let bigintZero: bigint = 0n

// ============================================================================
// 第二部分：布尔类型 (Boolean Type)
// ============================================================================

/**
 * boolean 类型 - 逻辑布尔值
 * 只有两个可能的值: true 和 false
 */
let boolTrue: boolean = true
let boolFalse: boolean = false
let boolValue: boolean = (10 > 5)

// 布尔运算
let and: boolean = true && false   // false
let or: boolean = true || false    // true
let not: boolean = !true            // false

// ============================================================================
// 第三部分：字符串类型 (String Type)
// ============================================================================

/**
 * string 类型 - 文本数据
 * UTF-16 编码
 */
let stringDoubleQuotes: string = "Hello, ArkTS!"
let stringSingleQuotes: string = 'Hello, ArkTS'
let stringMultiline: string = `Line 1
Line 2
Line 3`
let stringEmpty: string = ""
let stringUnicode: string = "你好，世界！"
let stringEscape: string = "Line 1\nLine 2\tTabbed"

// 字符串拼接
let greeting: string = "Hello, " + "World"

// 模板字符串
let age: number = 30
let message: string = `I'm ${age} years old`

// ============================================================================
// 第四部分：字符类型 (Character Type - Experimental)
// ============================================================================

/**
 * char 类型 - 32位 Unicode 码点
 * 范围: U+0000 到 U+10FFFF
 *
 * ⚠️ 重要: 必须使用 c'...' 语法，普通 '...' 是字符串类型
 */
let charA: char = c'A'
let charZ: char = c'Z'
let charLowerA: char = c'a'
let charDigit: char = c'0'
let charSpace: char = c' '

// Unicode 字符
let charChinese: char = c'中'
let charJapanese: char = c'あ'

// 转义字符
let charNewline: char = c'\n'       // 换行符 (Line Feed)
let charTab: char = c'\t'           // 水平制表符
let charBackslash: char = c'\\'     // 反斜杠
let charSingleQuote: char = c'\''   // 单引号
let charNull: char = c'\0'          // 空字符

// 十六进制转义
let charHex00: char = c'\x00'       // 空字符
let charHex7F: char = c'\x7F'       // DEL 字符
let charHexFF: char = c'\xFF'       // ÿ

// Unicode 转义
let charUnicode0041: char = c'\u0041'  // 字母 A
let charUnicode4E2D: char = c'\u4E2D'  // 中文字符 '中'

// ============================================================================
// 第五部分：特殊类型 (Special Types)
// ============================================================================

/**
 * 1. void 类型
 * 用于不返回值的函数
 */
function voidFunction(): void {
    console.log("This function returns void")
}

function doNothing(): void {
    // 无返回值
}

/**
 * 2. null 类型
 * 表示空引用
 * 通常与联合类型一起使用表示可空类型
 */
let nullableString: string | null = null
let nullableNumber: number | null = null

function getName(): string | null {
    return null
}

let name: string | null = getName()
if (name !== null) {
    console.log(name)  // 使用 name
}

/**
 * 3. undefined 类型
 * 表示未定义的值
 * 用于可选属性
 */
let optionalString: string | undefined = undefined
let optionalNumber: number | undefined = undefined

// 可选属性
interface Config {
    required: string
    optional?: number  // 相当于 number | undefined
}

/**
 * 4. never 类型
 * 底类型，用于永不返回的函数
 */
function throwError(message: string): never {
    throw new Error(message)
}

function infiniteLoop(): never {
    while (true) {
        // 永不退出
    }
}

// ============================================================================
// 第六部分：数组类型 (Array Types)
// ============================================================================

/**
 * 1. 动态数组 (Array<T>)
 * 可调整大小的数组
 */
let intArray: int[] = [1, 2, 3, 4, 5]
let stringArray: string[] = ["a", "b", "c"]
let numberArray: number[] = [1.1, 2.2, 3.3]
let booleanArray: boolean[] = [true, false, true]

// Array<T> 语法
let intArrayAlt: Array<int> = [1, 2, 3]
let stringArrayAlt: Array<string> = ["x", "y", "z"]

// 数组操作
intArray.push(6)           // 添加元素
let arrayLength: int = intArray.length  // 获取长度
let firstElement: int = intArray[0]      // 访问元素
intArray[0] = 10           // 修改元素

/**
 * 2. 只读数组 (readonly T[])
 * 不能修改的数组
 */
function sum(arr: readonly number[]): number {
    console.log(arr[0])   // OK: 读取
    // arr[0] = 5         // ERROR: 不能修改
    return 0
}

let numbers: number[] = [1, 2, 3]
sum(numbers)  // OK: number[] 可赋值给 readonly number[]

/**
 * 3. 元组类型 (Tuple Types)
 * 固定长度、固定类型的数组
 */
let tuple2: [number, string] = [10, "20"]
let tuple3: [number, string, boolean] = [1, "two", true]
let tuple4: [int, string, boolean, double] = [1, "two", true, 3.14]

// 访问元素
let x: number = tuple2[0]
let y: string = tuple2[1]

/**
 * 4. 固定大小数组 (FixedArray<T>) - 实验性特性
 * 固定长度的数组，性能更好
 *
 * ⚠️ 注意: FixedArray<T> 和 Array<T> 是不兼容的类型
 */
let fixedNums: FixedArray<number> = [1, 2, 3]
let fixedStrings: FixedArray<string> = ["a", "b", "c"]
let fixedInts: FixedArray<int> = [1, 2, 3, 4, 5]

// 使用构造函数创建 FixedArray
let fixedArrayDefault: FixedArray<number> = new FixedArray<number>(3)       // [0.0, 0.0, 0.0]
let fixedArrayFill: FixedArray<string> = new FixedArray<string>(3, "a")     // ["a", "a", "a"]
let fixedArrayGenerated: FixedArray<int> = new FixedArray<int>(5, 2)  // [0, 2, 4, 6, 8]

// FixedArray 访问
fixedNums[0] = 10  // OK: 修改元素
let fixedLen: int = fixedNums.length  // OK: 获取长度

// ⚠️ 错误: FixedArray 和 Array 不兼容
// let fixed: FixedArray<number> = numberArray  // 错误

// ============================================================================
// 第七部分：联合类型 (Union Types)
// ============================================================================

/**
 * 联合类型 - 使用 | 组合多个类型
 * 表示值可以是其中任意一种类型
 */
let numberOrString: number | string = 42
numberOrString = "hello"  // OK

// let intOrLong: int | long = 42  // Semantic error ESE101680: Ambiguous value 42, fits into multiple types
// intOrLong = 9999999999999999

let stringOrBoolean: string | boolean = "text"
stringOrBoolean = true

// 可选类型（联合 null）
let nullableValue: number | null = null

// 可选类型（联合 undefined）
let optionalValue: number | undefined = undefined

// ============================================================================
// 第八部分：接口继承代替交集类型
// ============================================================================

/**
 * ArkTS 不支持交集类型 (&)，使用接口继承代替
 */

interface Named {
    name: string
}

interface Aged {
    age: number
}

// 使用接口继承代替交集类型
interface Person extends Named, Aged {
}

let person: Person = {
    name: "Alice",
    age: 30
}

// 多接口继承
interface WithId {
    id: number
}

interface WithTimestamp {
    timestamp: number
}

interface WithVersion {
    version: int
}

interface Entity extends WithId, WithTimestamp, WithVersion {
}

let entity: Entity = {
    id: 1,
    timestamp: Date.now(),
    version: 1
}

// ============================================================================
// 第九部分：枚举类型 (Enum Types)
// ============================================================================

/**
 * 1. 数值枚举（默认从 0 开始）
 */
enum Direction {
    North,  // 0
    South,  // 1
    East,   // 2
    West    // 3
}

let dir: Direction = Direction.North
console.log(dir)  // 0

/**
 * 2. 字符串枚举
 */
enum Color {
    Red = "red",
    Green = "green",
    Blue = "blue"
}

let color: Color = Color.Red
console.log(color)  // "red"

/**
 * 3. 显式数值枚举
 */
enum Priority {
    Low = 1,
    Medium = 5,
    High = 10
}

let priority: Priority = Priority.High

/**
 * 4. 计算值枚举
 */
enum Size {
    Small = 1,
    Medium = Size.Small * 2,
    Large = Size.Medium * 2
}

let size: Size = Size.Large  // 4

/**
 * 5. 带类型的枚举
 * ⚠️ 注意: 类型注解使用小写 number/string
 */
enum StatusCode {
    OK = 200,
    NotFound = 404,
    ServerError = 500
}

enum Message {
    Hello = "hi",
    Bye = "goodbye"
}

// ============================================================================
// 第十部分：接口类型 (Interface Types)
// ============================================================================

/**
 * 1. 基本接口
 */
interface Point {
    x: number
    y: number
}

let point: Point = { x: 10, y: 20 }

/**
 * 2. 带只读属性的接口
 */
interface NamedPoint {
    readonly name: string
    x: number
    y: number
}

let namedPoint: NamedPoint = { name: "Origin", x: 0, y: 0 }
// namedPoint.name = "New"  // ERROR: 只读属性

/**
 * 3. 带方法的接口
 */
interface Shape {
    area(): number
    perimeter(): number
}

/**
 * 4. 接口继承
 */
interface Drawable {
    draw(): void
}

interface ColoredShape extends Drawable {
    color: string
}

class ColoredCircle implements ColoredShape {
    color: string = "red"

    public draw(): void {
        console.log("Drawing colored circle")
    }
}

/**
 * 5. 多接口继承
可以
interface Readable {
    read(): string
}

interface Writable {
    write(data: string): void
}

interface ReadWrite extends Readable, Writable {
    close(): void
}

class File implements ReadWrite {
    public read(): string {
        return "data"
    }

    public write(data: string): void {
        console.log("Writing: " + data)
    }

    public close(): void {
        console.log("File closed")
    }
}

// ============================================================================
// 第十一部分：类类型 (Class Types)
// ============================================================================

/**
 * 1. 基本类
 */
class Animal {
    private name: string
    public age: number

    constructor(name: string, age: number) {
        this.name = name
        this.age = age
    }

    public getName(): string {
        return this.name
    }

    public speak(): string {
        return "Some sound"
    }
}

let animal: Animal = new Animal("Generic", 5)

/**
 * 2. 继承类
 */
class Dog extends Animal {
    constructor(name: string, age: number) {
        super(name, age)
    }

    public override speak(): string {
        return "Bark!"
    }
}

let dog: Dog = new Dog("Buddy", 3)

/**
 * 3. 抽象类
 */
abstract class ShapeBase {
    abstract area(): number

    public describe(): string {
        return `Area: ${this.area()}`
    }
}

class Circle extends ShapeBase {
    private radius: number = 0

    constructor(radius: number) {
        super()
        this.radius = radius
    }

    public area(): number {
        return 3.14159 * this.radius * this.radius
    }
}

let circle: Circle = new Circle(5)

/**
 * 4. 静态成员类
 */
class MathUtils {
    public static PI: number = 3.14159

    public static square(n: number): number {
        return n * n
    }
}

let pi: number = MathUtils.PI
let squared: number = MathUtils.square(5)

// ============================================================================
// 第十二部分：类型别名 (Type Aliases)
// ============================================================================

/**
 * 类型别名 - 使用 type 关键字定义
 */
type MyNumber = number
type ID = number
type Name = string
type StringOrNumber = string | number
type Coordinates = [number, number]

interface Point3D {
    x: number
    y: number
    z: number
}

let myNum: MyNumber = 42
let userId: ID = 123
let userName: Name = "Alice"
let coords: Coordinates = [10, 20]
let point3d: Point3D = { x: 1, y: 2, z: 3 }

// 泛型类型别名
type Optional<T> = T | null
type Maybe<T> = T | undefined
type Nullable<T> = T | null | undefined

let optionalId: Optional<number> = null
let maybeName: Maybe<string> = undefined
let nullableValueAlias: Nullable<string> = null

// ============================================================================
// 第十三部分：泛型类型 (Generic Types)
// ============================================================================

/**
 * 1. 泛型函数
 */
function identity<T>(value: T): T {
    return value
}

let intIdentity: int = identity<int>(42)
let stringIdentity: string = identity<string>("hello")

/**
 * 2. 泛型接口
 */
interface Box1<T> {
    value: T
    get(): T
    set(value: T): void
}

/**
 * 3. 泛型类
 */
class Container<T> {
    private value: T

    constructor(value: T) {
        this.value = value
    }

    public get(): T {
        return this.value
    }

    public set(value: T): void {
        this.value = value
    }
}

let intContainer: Container<int> = new Container<int>(42)
let stringContainer: Container<string> = new Container<string>("hello")

// ============================================================================
// 第十四部分：类型转换和数值扩展 (Type Conversions)
// ============================================================================

/**
 * 数值类型扩展转换 (Widening Conversions)
 * 较小的数值类型可以隐式转换为较大的类型
 *
 * byte → short → int → long → float → double
 */
let b: byte = 1
let s: short = b              // byte → short
let i: int = s                // short → int
let l: long = i               // int → long
let f: float = l              // long → float (可能精度损失)
let d: double = f             // float → double

// int 是 number 的子类型
let numFromInt: number = intValue  // int → number (double)

/**
 * 显式类型转换
 * 较大类型转换为较小类型需要显式转换
 */
let doubleNum: double = 3.14
let intNum: int = doubleNum.toInt()   // 显式转换，截断为 3

let longNum: long = 100
let shortNum: short = longNum.toShort()  // 显式转换

/**
 * 数值语义差异示例
 * ArkTS 中整数除法返回整数，TypeScript 返回浮点数
 */
let n = 1
console.log(n / 2)
// TypeScript: 输出 0.5（浮点除法）
// ArkTS: 输出 0（整数除法）

/**
 * typeof 类型守卫
 */
function processValue(value: number | string): void {
    if (typeof value === "number") {
        console.log("Number: " + value)
    } else if (typeof value === "string") {
        console.log("(" + value)
    }
}

/**
 * instanceof 类型守卫
 */
class Bird {
    public fly(): void {
        console.log("Flying")
    }
}

class Fish {
    public swim(): void {
        console.log("Swimming")
    }
}

function move(animal: Bird | Fish): void {
    if (animal instanceof Bird) {
        animal.fly()
    } else {
        animal.swim()
    }
}

// ============================================================================
// 第十五部分：对象类型字面量
// ============================================================================

/**
 * 对象类型 - 必须使用 interface 声明
 */
interface PersonType {
    name: string
    age: number
    email?: string           // 可选属性
    readonly id: number      // 只读属性
}

let personObj: PersonType = {
    name: "John",
    age: 30,
    id: 1
}

// ============================================================================
// 第十六部分：预定义引用类型与对象类型 (Any / Object / Function / Tuple)
// ============================================================================

/**
 * Any 类型 - ArkTS 预定义 nullish 顶层类型
 * 注意：Any 没有字段和方法，不能按 TypeScript any 使用。
 */
let anyFromInt: Any = 42
let anyFromString: Any = "hello"
let anyFromNull: Any = null
let anyFromUndefined: Any = undefined

/**
 * Object 类型 - 所有对象的基类型
 */
let obj: Object = new Object()
let objFromString: Object = "hello"
let objFromNumber: Object = 42

/**
 * object 类型 - 非原始类型的类型
 * ⚠️ 注意: object/Object 类型不能直接用对象字面量初始化
 */
interface KeyValue {
    key: string
}

let classObj: KeyValue = { key: "value" }

/**
 * Function 类型 - 任意函数类型的直接超接口
 * Function 类型变量不能直接调用，具体调用需使用函数类型或 unsafeCall。
 */
function functionTypeFactorSource(value: int): int {
    return value + 1
}

let functionAsObject: Function = functionTypeFactorSource
let callableFunctionType: (value: int) => int = functionTypeFactorSource
let callableFunctionResult: int = callableFunctionType(1)

/**
 * Tuple 类型 - 任意 tuple 类型的抽象超类
 */
let emptyTupleFactor: [] = []
let tupleAsTuple: Tuple = tuple2
let readonlyTupleFactor: readonly [number, string] = [1, "readonly"]

// ============================================================================
// 第十七部分：函数类型 (Function Types)
// ============================================================================

/**
 * 函数类型定义
 */
type MathOperation = (a: number, b: number) => number

let add: MathOperation = (a: number, b: number): number => {
    return a + b
}

let multiply: MathOperation = (a: number, b: number): number => {
    return a * b
}

type OptionalParamFunction = (value?: int) => int
let optionalParamFunction: OptionalParamFunction = (value?: int): int => {
    if (value === undefined) {
        return 0
    }
    return value
}

type RestParamFunction = (...items: int[]) => int
let restParamFunction: RestParamFunction = (...items: int[]): int => {
    return items.length
}

function genericIdentityFunction<T>(value: T): T {
    return value
}

let genericIdentityInt: int = genericIdentityFunction<int>(1)

/**
 * lambda 表达式作为类型来源因子
 * lambda 的静态类型是 function type，可以组合到变量、参数、返回值、数组元素和 union 中。
 */
type LambdaIntToInt = (value: int) => int

let lambdaAsVariable: LambdaIntToInt = (value: int): int => {
    return value + 1
}

function lambdaAsParameter(callback: LambdaIntToInt, value: int): int {
    return callback(value)
}

function lambdaAsReturn(): LambdaIntToInt {
    return (value: int): int => {
        return value * 2
    }
}

let lambdaArray: Array<LambdaIntToInt> = [
    (value: int): int => { return value + 1 },
    (value: int): int => { return value * 2 }
]

type LambdaOrNull = LambdaIntToInt | null
let lambdaUnionValue: LambdaOrNull = lambdaAsVariable

let lambdaFactorResult1: int = lambdaAsParameter(lambdaAsVariable, 1)
let lambdaFactorResult2: int = lambdaAsReturn()(2)
let lambdaFactorResult3: int = lambdaArray[0](3)

// ============================================================================
// 第十八部分：keyof 类型和 Utility Types
// ============================================================================

class KeyofTypeFactor {
    name: string = ""
    age: int = 0
}

let keyofName: keyof KeyofTypeFactor = "name"
let stringLiteralTypeFactor: "arkts" = "arkts"

interface UtilityIssue {
    title?: string
    count: int
}

type AwaitedString = Awaited<Promise<string>>
type NonNullableString = NonNullable<string | null | undefined>
type PartialIssue = Partial<UtilityIssue>
type RequiredIssue = Required<UtilityIssue>
type ReadonlyIssue = Readonly<UtilityIssue>
type RecordDirection = Record<"left" | "right", int>
type FunctionReturnType = ReturnType<() => int>

let awaitedStringValue: AwaitedString = "done"
let nonNullableStringValue: NonNullableString = "value"
let partialIssueValue: PartialIssue = { title: "optional" }
let requiredIssueValue: RequiredIssue = { title: "required", count: 1 }
let readonlyIssueValue: ReadonlyIssue = { title: "readonly", count: 2 }
let recordDirectionValue: RecordDirection = { "left": 1, "right": 2 }
let returnTypeValue: FunctionReturnType = 3

// ============================================================================
// 第十九部分：Promise 类型 (异步类型)
// ============================================================================

/**
 * Promise 类型 - 异步操作
 */
async function asyncFunction(): Promise<string> {
    return "Async result"
}

async function asyncWithNumber(): Promise<number> {
    return 42
}

async function callAsync(): Promise<void> {
    let result: string = await asyncFunction()
    console.log(result)
}

// ============================================================================
// 第二十部分：Map 和 Set 类型
// ============================================================================

/**
 * Map 类型 - 键值对集合
 */
let stringMap: Map<string, number> = new Map<string, number>()
stringMap.set("key1", 100)
stringMap.set("key2", 200)
let mapValue: number | undefined = stringMap.get("key1")

/**
 * Set 类型 - 唯一值集合
 */
let numberSet: Set<number> = new Set<number>()
numberSet.add(1)
numberSet.add(2)
numberSet.add(3)
numberSet.add(1)  // 重复值被忽略

// ============================================================================
// 总结
// ============================================================================

/*
 * 本文件展示了 ArkTS 静态语言的所有类型：
 *
 * 1. 预定义数值类型: byte, short, int, long, float, double, number, bigint
 * 2. 布尔类型: boolean
 * 3. 字符串类型: string
 * 4. 字符类型: char (实验性)
 * 5. 特殊类型: void, null, undefined, never
 * 6. 数组类型: Array<T>, FixedArray<T>, readonly T[], tuple
 * 7. 联合类型: T | U
 * 8. 接口继承: 代替交集类型 (&)
 * 9. 枚举类型: enum
 * 10. 接口类型: interface
 * 11. 类类型: class
 * 12. 类型别名: type
 * 13. 泛型类型: <T>
 * 14. 函数类型: (params) => ReturnType
 * 15. 预定义引用类型: Any, Object, Function, Tuple
 * 16. keyof 类型和字面量类型
 * 17. Utility Types: Awaited, NonNullable, Partial, Required, Readonly, Record, ReturnType
 * 18. Promise 类型: Promise<T>
 * 19. Map 和 Set 类型: Map<K,V>, Set<T>
 *
 * 所有类型都遵循 ArkTS 静态强类型规范，确保类型安全。
 */

// ArkTS 静态语言 - 元组类型（Tuple）简洁定义
// 基于 ArkTS 静态语言规范

// =============================================================================
// 1. 基本 Tuple 声明
// =============================================================================

// 标准 Tuple 声明
let basicTuple: [number, string] = [1, "hello"];

// 多类型 Tuple
let multiTypeTuple: [number, number, string, boolean, Object] = [6, 7, "abc", true, 42];

// 空 Tuple
let emptyTuple: [] = [];

// =============================================================================
// 2. 元组元素访问
// =============================================================================

let indexedTuple: [number, string] = [10, "abc"];
let index0: number = indexedTuple[0];  // 10
let index1: string = indexedTuple[1];  // "abc"

// =============================================================================
// 3. 类型安全规则
// =============================================================================

// ✅ 正确：元素数量和类型都匹配
let typeSafeTuple: [string, number, boolean] = ["value", 42, true];

// ❌ 错误：数量不匹配
// let error1: [number, string] = [1];                    // 元素不足
// let error2: [number, string] = [1, "a", true];         // 元素过多

// ❌ 错误：类型不匹配
// let error3: [number, string] = [1, 2];                // 类型错误

// ❌ 错误：顺序不匹配
// let error4: [number, string] = ["hello", 42];          // 顺序错误

// ❌ 错误：越界访问
// let outOfBounds = indexedTuple[2];  // ❌ 编译时错误

// =============================================================================
// 4. readonly 元组
// =============================================================================

let readonlyTuple: readonly [number, string] = [1, "hello"];

// ❌ 禁止修改 readonly 元组
// readonlyTuple[0] = 42;  // ❌ 编译时错误

// 函数参数传递限制
function modifyTuple(tuple: [number, string]): void {
    tuple[0] = 99;
}

let readonlyTest: readonly [number, string] = [1, "hello"];
// modifyTuple(readonlyTest);  // ❌ readonly 不能传递给可变参数

// =============================================================================
// 5. 嵌套元组
// =============================================================================

let nestedTuple: [number, [string, boolean]] = [1, ["a", true]];
let deepNestedTuple: [number, [string, [boolean, number]]] = [1, ["a", [true, 42]]];

// =============================================================================
// 6. 包含 Class 和 Interface 的元组
// =============================================================================

// 定义 Class 和 Interface
class Person {
    name: string;
    age: number;

    constructor(name: string, age: number) {
        this.name = name;
        this.age = age;
    }

    introduce(): string {
        return `My name is ${this.name}, I'm ${this.age} years old.`;
    }
}

interface Contact {
    email: string;
    phone: string;
}

// 元组包含 Class 实例
let personTuple: [Person, number] = [new Person("张三", 25), 42];

// 元组包含 Interface 实例
let contactTuple: [Contact, boolean] = [
    { email: "zhangsan@example.com", phone: "13800138000" },
    true
];

// 混合基础类型和复杂对象
let complexTuple: [string, Person, Contact, number] = [
    "用户信息",
    new Person("李四", 30),
    { email: "lisi@example.com", phone: "13900139000" },
    100
];

// 元组中的类数组（Class 的实例数组）
class Product {
    id: number;
    name: string;

    constructor(id: number, name: string) {
        this.id = id;
        this.name = name;
    }
}

let productTuple: [Product[], string, boolean] = [
    [
        new Product(1, "手机"),
        new Product(2, "电脑"),
        new Product(3, "平板")
    ],
    "电子产品列表",
    true
];

// 使用接口作为元组约束
interface DataPoint {
    value: number;
    timestamp: Date;
}

let dataTuple: [DataPoint, string, boolean][] = [
    [
        { value: 25.5, timestamp: new Date() },
        "温度传感器",
        true
    ],
    [
        { value: 60.2, timestamp: new Date() },
        "湿度传感器",
        false
    ]
];

// =============================================================================
// 7. 函数返回元组
// =============================================================================

function createTuple(): [string, number] {
    return ["result", 42];
}

let returnedTuple: [string, number] = createTuple();

function processTuple([id, name, isActive]: [number, string, boolean]): void {
    console.log(`ID: ${id}, Name: ${name}, Active: ${isActive}`);
}

let userInfo: [number, string, boolean] = [1, "John", true];
processTuple(userInfo);

// =============================================================================
// 8. 类型别名（推荐使用）
// =============================================================================

type Point2D = [number, number];            // 2D 坐标点
type RGB = [number, number, number];         // RGB 颜色值
type PersonInfo = [string, number, boolean]; // 姓名，年龄，状态
type Coordinates3D = [number, number, number]; // 3D 坐标

// 包含 Class 和 Interface 的类型别名
type PersonContactTuple = [Person, Contact];  // 人员和联系方式
type ProductListTuple = [Product[], string]; // 产品列表和描述
type SensorDataTuple = [DataPoint, string]; // 传感器数据和信息

// =============================================================================
// 9. 实际应用场景
// =============================================================================

// ✅ 表示坐标
let position: Point2D = [10, 20];
let color: RGB = [255, 128, 0];

// ✅ 函数返回多个值
function getUserData(id: number): PersonInfo {
    return ["张三", 25, true];
}

const [name, age, active] = getUserData(123);

// ✅ 处理包含复杂对象的元组
function processUserContact(tuple: PersonContactTuple): string {
    const [person, contact] = tuple;
    return `${person.name} - ${contact.email}`;
}

function processProductList(tuple: ProductListTuple): string {
    const [products, description] = tuple;
    const productNames = products.map(p => p.name).join(", ");
    return `${description}: ${productNames}`;
}

// ✅ 使用包含 Class 的元组
console.log(processUserContact(myContact));
console.log(processProductList(myProducts));

// ✅ 配置数据
type Config = readonly [string, number, boolean];
const appConfig: Config = ["localhost", 8080, true];

// ✅ 使用包含 Class 的元组类型
let myContact: PersonContactTuple = [
    new Person("王五", 28),
    { email: "wangwu@example.com", phone: "13700137000" }
];

let myProducts: ProductListTuple = [
    [
        new Product(101, "键盘"),
        new Product(102, "鼠标")
    ],
    "办公配件"
];

// =============================================================================
// 11. readonly 最佳实践
// =============================================================================

type ImmutablePoint = readonly [number, number];
const origin: ImmutablePoint = [0, 0];
// origin[0] = 1;  // ❌ 禁止修改

// readonly 包含对象的元组
type readonlyPersonContactTuple = readonly [Person, Contact];
const readonlyContact: readonlyPersonContactTuple = [
    new Person("赵六", 35),
    { email: "zhaoliu@example.com", phone: "13600136000" }
];

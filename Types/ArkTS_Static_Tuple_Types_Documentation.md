# ArkTS 静态语言元组类型（Tuple Types）完整定义文档

## 概述

本文档基于 ArkTS 静态语言规范（/arkts-static-spec），详细定义了 ArkTS 中元组类型的语法、语义和使用规则。

---

## 1. 元组类型基础定义

### 1.1 基本 Tuple 声明

```typescript
// 标准 Tuple 声明
let basicTuple: [number, string] = [1, "hello"];

// 多类型 Tuple
let multiTypeTuple: [number, number, string, boolean, Object] = [6, 7, "abc", true, 42];

// 空 Tuple（TypeScript 兼容）
let emptyTuple: [] = [];
```

### 1.2 类型安全保证

```typescript
// 元素数量必须匹配类型数量
let typeSafeTuple: [string, number, boolean] = ["value", 42, true];

// 严格类型检查
// let errorTuple: [string, number] = [42, "value"];  // ❌ 编译错误：顺序不匹配
```

### 1.3 索引访问规则

```typescript
let indexedTuple: [number, string] = [10, "abc"];
let index0: number = indexedTuple[0];  // 10
let index1: string = indexedTuple[1];  // "abc"

// 编译时错误示例
// let runtimeIndex: number = 1;
// let value = indexedTuple[runtimeIndex];  // ❌ 索引必须是常量表达式

// let outOfBounds = indexedTuple[2];  // ❌ 越界访问错误
```

---

## 2. readonly 元组类型

### 2.1 readonly Tuple 声明

```typescript
let readonlyTuple: readonly [number, string] = [1, "hello"];
```

### 2.2 元素修改禁止

```typescript
// readonlyTuple[0] = 42;  // ❌ 编译错误：禁止修改元素

// 函数参数传递限制
function modifyTuple(tuple: [number, string]): void {
    tuple[0] = 99;
}

let readonlyTest: readonly [number, string] = [1, "hello"];
// modifyTuple(readonlyTest);  // ❌ 编译错误：readonly 不能传递给可变参数
```

### 2.3 readonly 的使用场景

```typescript
// 不可变数据结构
const point: readonly [number, number] = [0, 0];
// point[0] = 1;  // 禁止修改，确保数据不变性

// 配置数据
const config: readonly [string, number, boolean] = ["host", 8080, true];
// config[1] = 9090;  // 禁止运行时修改
```

---

## 3. 嵌套元组类型

### 3.1 简单嵌套 Tuple

```typescript
let nestedTuple: [number, [string, boolean]] = [1, ["a", true]];
```

### 3.2 多层嵌套 Tuple

```typescript
let deepNestedTuple: [number, [string, [boolean, number]]] = [1, ["a", [true, 42]]];
```

### 3.3 复杂嵌套结构

```typescript
let complexNested: [string, number, [boolean, [string, [number, boolean]]]] =
    ["name", 25, [true, ["city", [123, false]]]];
```

### 3.4 嵌套访问

```typescript
let example: [number, [string, boolean]] = [1, ["test", true]];
let innerString: string = example[1][0];  // "test"
let innerBoolean: boolean = example[1][1];  // true
```

---

## 4. 元组与泛型

### 4.1 基本泛型元组

```typescript
type Pair<T, U> = [T, U];
let numberStringPair: Pair<number, string> = [1, "one"];
let booleanArrayPair: Pair<boolean, string[]> = [true, ["a", "b"]];
```

### 4.2 只读泛型元组

```typescript
type ReadonlyPair<T, U> = readonly [T, U];
let readonlyGenericPair: ReadonlyPair<string, number> = ["text", 42];
```

### 4.3 嵌套泛型元组

```typescript
type GenericNested<T, U, V> = [T, [U, V]];
let example: GenericNested<string, number, boolean> =
    ["test", [123, true]];
```

---

## 5. 元组类型推断

### 5.1 字面量推断

```typescript
let inferredLiteral: ["hello", 42] = ["hello", 42];
// inferredLiteral = ["world", 99];  // ✅ 推断为 [string, number]
// inferredLiteral = ["hello", "42"];  // ❌ second element must be number
```

### 5.2 函数返回 Tuple

```typescript
function createTuple(): [string, number] {
    return ["result", 42];
}
let returnedTuple: [string, number] = createTuple();
```

### 5.3 解构推断

```typescript
function createCoordinate(): [number, number] {
    return [0, 0];
}
const [x, y] = createCoordinate();  // x: number, y: number
```

---

## 6. 元组与联合类型

### 6.1 元素类型为联合类型

```typescript
let unionElementTuple: [string | number, boolean] = ["test", true];
unionElementTuple = [42, false];  // ✅ 允许类型变化
```

### 6.2 元组类型联合

```typescript
type StringNumTuple = [string, number];
type BoolObjTuple = [boolean, Object];
type TupleUnion = StringNumTuple | BoolObjTuple;

let unionTuple: TupleUnion = ["text", 123];  // StringNumTuple
let unionTuple2: TupleUnion = [true, {}];   // BoolObjTuple
```

### 6.3 复杂联合元素

```typescript
type ComplexUnionTuple = [string | number | boolean, number[] | string[]];
let complexUnion: ComplexUnionTuple = [true, [1, 2, 3]];
```

---

## 7. 元组解构

### 7.1 基本解构

```typescript
let tupleForDestruct: [number, string, boolean] = [1, "text", true];
let [num, str, bool] = tupleForDestruct;
```

### 7.2 解构时重命名

```typescript
let [x, y, z] = tupleForDestruct;  // 使用有意义的变量名
```

### 7.3 跳过元素

```typescript
let [first, , third] = tupleForDestruct;  // 跳过第二个元素
```

### 7.4 解构到新变量

```typescript
let [a, b] = [42, "hello"];  // a: number, b: string
```

---

## 8. 元组作为函数参数

### 8.1 使用元组传递参数

```typescript
function processTuple([id, name, isActive]: [number, string, boolean]): void {
    console.log(`ID: ${id}, Name: ${name}, Active: ${isActive}`);
}

let userInfo: [number, string, boolean] = [1, "John", true];
processTuple(userInfo);
```

### 8.2 返回元组

```typescript
function createCoordinate(): [number, number] {
    return [0, 0];
}

const [x, y] = createCoordinate();
```

---

## 9. 元组与接口的兼容性

### 9.1 元组赋值给 Object 类型

```typescript
let tupleToObject: [number, string] = [1, "test"];
let obj: Object = tupleToObject;  // ✅ 允许
```

### 9.2 类型限制

```typescript
// 元组不能直接赋值给接口（类型不匹配）
interface Person {
    id: number;
    name: string;
}

// let tupleAsInterface: Person = [1, "John"];  // ❌ 类型不匹配
```

---

## 10. 高级元组用法

### 10.1 可选元素模拟

```typescript
type OptionalElementTuple = [number, string | undefined];
let optionalTuple: OptionalElementTuple = [1, undefined];
```

### 10.2 剩余元素模拟

```typescript
type RestElementTuple = [number, ...string[]];
let restTuple: RestElementTuple = [1, "a", "b", "c"];
```

### 10.3 标记元组

```typescript
type TaggedTuple<T> = [T, ...string[]];
function processTaggedTuple<T>(tuple: TaggedTuple<T>): void {
    console.log(`Tag: ${tuple[0]}`);
}

let tagged: TaggedTuple<number> = [42, "info", "data"];
```

---

## 11. 元组类型守卫

### 11.1 类型收窄

```typescript
type AnyTuple = [number, string] | [string, number];

function isNumberFirst(tuple: AnyTuple): tuple is [number, string] {
    return typeof tuple[0] === 'number';
}

function processAnyTuple(tuple: AnyTuple): void {
    if (isNumberFirst(tuple)) {
        // tuple 被收窄为 [number, string]
        console.log(`Number first: ${tuple[0]}, string: ${tuple[1]}`);
    } else {
        // tuple 被收窄为 [string, number]
        console.log(`String first: ${tuple[0]}, number: ${tuple[1]}`);
    }
}
```

### 11.2 使用类型守卫

```typescript
let mixedTuple: AnyTuple = ["hello", 42];
processAnyTuple(mixedTuple);
```

---

## 12. 元组默认值和初始化

### 12.1 必须显式初始化

```typescript
let mustInitialize: [number, string];
// console.log(mustInitialize);  // ❌ 编译错误：未初始化
```

### 12.2 使用函数创建默认元组

```typescript
function createDefaultTuple(): [number, string] {
    return [0, ""];
}

let initialized: [number, string] = createDefaultTuple();
```

---

## 13. 元组性能考虑

### 13.1 内存布局

```typescript
// 元组的内存布局是连续的，元素紧密排列
let performanceTuple: [number, number, number] = [1, 2, 3];
```

### 13.2 访问速度

```typescript
// 元组访问速度非常快，因为索引直接计算偏移量
let accessValue: number = performanceTuple[0];  // O(1) 时间复杂度
```

---

## 14. 元组最佳实践

### 14.1 使用有意义的类型别名

```typescript
type RGB = [number, number, number];        // RGB 颜色值
type Point2D = [number, number];            // 2D 坐标点
type PersonInfo = [string, number];        // 姓名，年龄
```

### 14.2 避免过长的元组

```typescript
// ✅ 推荐
type User = [string, number, boolean];

// ❌ 避免（难以维护）
type MessyData = [number, string, boolean, number, string, any, Object, string];
```

### 14.3 使用 readonly 确保不可变性

```typescript
type ImmutablePoint = readonly [number, number];
const origin: ImmutablePoint = [0, 0];
// origin[0] = 1;  // ❌ 禁止修改
```

---

## 15. 元组类型系统规则总结

### 15.1 类型安全性

1. 元素数量必须匹配
2. 元素顺序必须匹配
3. 元素类型必须匹配

### 15.2 访问规则

1. 只能使用常量索引
2. 禁止越界访问
3. 禁止动态索引

### 15.3 不可变性

1. 普通：可修改元素
2. readonly：禁止修改元素

### 15.4 兼容性

1. 可赋值给 Object 类型
2. 与数组类型不兼容

### 15.5 使用限制

1. 没有默认值
2. 没有 length 属性
3. 不能使用数组方法

---

## 16. 常见错误示例

### 16.1 编译时错误

```typescript
// 1. 类型不匹配
let error1: [number, string] = [1, 2];  // ❌ second element must be string

// 2. 数量不匹配
let error2: [number, string] = [1];      // ❌ 需要两个元素
let error3: [number, string] = [1, "a", true];  // ❌ 三个元素

// 3. 越界访问
let error4: [number, string] = [1, "a"];
// let value = error4[2];  // ❌ compile-time error

// 4. 动态索引
let index: number = 0;
// let value = error4[index];  // ❌ 索引必须是常量
```

### 16.2 类型混淆

```typescript
// 元组 vs 数组
let tuple: [number, string] = [1, "a"];
let array: number[] = [1, 2, 3];

// tuple = array;  // ❌ 类型不兼容
// array = tuple;  // ❌ 类型不兼容
```

---

## 17. 使用场景推荐

### 17.1 函数返回值

```typescript
// ✅ 使用元组返回多个值
function getUserInfo(id: number): [string, number, boolean] {
    // 模拟查询
    return ["John", 25, true];
}

const [name, age, active] = getUserInfo(1);
```

### 17.2 数据结构

```typescript
// ✅ 表示固定结构的数据
type Point3D = [number, number, number];  // 3D 坐标
type Color = [number, number, number];   // RGB 颜色

// ✅ 配置项
type AppConfig = [string, number, boolean];  // [host, port, debug]
```

### 17.3 类型安全的 API

```typescript
// ✅ 确保 API 响应结构的类型安全
function fetchProduct(id: string): Promise<[string, number, string]> {
    // 返回 [name, price, category]
    return Promise.resolve(["Laptop", 999, "Electronics"]);
}
```

---

## 18. 总结

ArkTS 的元组类型提供了强大的类型安全机制，特别适合需要固定数量和类型的场景。通过使用元组类型，开发者可以：

1. 确保数据结构的完整性
2. 获得编译时类型检查
3. 实现更清晰的代码表达
4. 避免 JavaScript 中的运行时错误

记住元组类型的限制：元素固定、顺序固定、类型固定，这些限制正是元组类型的优势所在，它们确保了代码的健壮性和可维护性。
# ArkTS 函数定义完整参考

根据 ArkTS 静态语言规范，本文档全面梳理 ArkTS 中支持的所有函数定义方式。

---

## 目录

1. [函数声明语法](#函数声明语法)
2. [函数参数类型](#函数参数类型)
3. [返回值类型](#返回值类型)
4. [同步函数](#同步函数)
5. [异步函数](#异步函数)
6. [泛型函数](#泛型函数)
7. [函数重载](#函数重载)
8. [箭头函数（Lambda 表达式）](#箭头函数lambda-表达式)
9. [类方法](#类方法)
10. [静态方法](#静态方法)
11. [抽象方法](#抽象方法)
12. [构造函数](#构造函数)
13. [Getters 和 Setters](#getters-和-setters)
14. [原生函数](#原生函数)
15. [函数类型](#函数类型)
16. [函数调用表达式](#函数调用表达式)
17. [实验性特性](#实验性特性)
18. [限制说明](#限制说明)

---

## 函数声明语法

### 基本语法

```typescript
function functionName(param1: Type1, param2: Type2): ReturnType {
  // 函数体
  return returnValue
}
```

### 关键组成部分

```typescript
// 函数名（标识符）
// 参数列表（带类型注解）
// 返回类型注解
function add(a: number, b: number): number {
  return a + b
}
```

---

## 函数参数类型

### 必需参数

```typescript
function greet(name: string): string {
  return `Hello, ${name}!`
}
```

### 可选参数

```typescript
function greet(name: string, greeting?: string): string {
  return `${greeting || "Hello"}, ${name}!`
}
```

### 默认参数

```typescript
function greet(name: string, greeting: string = "Hello"): string {
  return `${greeting}, ${name}!`
}
```

### 联合类型参数

```typescript
function process(value: string | number): string {
  return value.toString()
}
```

### 数组类型参数

```typescript
function sum(numbers: number[]): number {
  return numbers.reduce((a, b) => a + b, 0)
}
```

### 元组类型参数

```typescript
function processPair(pair: [number, string]): string {
  return `${pair[0]}: ${pair[1]}`
}
```

### 只读参数

```typescript
function processArray(arr: readonly number[]): number {
  console.log(arr[0])  // OK: 读取
  // arr[0] = 5        // ERROR: 只读参数不能修改
  return arr.length
}
```

### 泛型参数

```typescript
function identity<T>(value: T): T {
  return value
}
```

### 基本类型参数

```typescript
// 各种数值类型参数
function processByte(value: byte): byte {
  return value
}

function processShort(value: short): short {
  return value
}

function processInt(value: int): int {
  return value
}

function processLong(value: long): long {
  return value
}

function processFloat(value: float): float {
  return value
}

function processDouble(value: double): double {
  return value
}

function processNumber(value: number): number {
  return value
}

function processBigint(value: bigint): bigint {
  return value
}

// 布尔类型参数
function processBoolean(flag: boolean): boolean {
  return !flag
}

// 字符串类型参数
function processString(text: string): string {
  return text.toUpperCase()
}

// 字符类型参数（实验性）
function processChar(ch: char): char {
  return ch  // char 类型的处理
}
```

### 多个泛型参数

```typescript
function pair<T, U>(first: T, second: U): [T, U] {
  return [first, second]
}

function triple<T, U, V>(a: T, b: U, c: V): [T, U, V] {
  return [a, b, c]
}

function map<T, U>(items: T[], fn: (item: T) => U): U[] {
  return items.map(fn)
}
```

### 剩余参数（Rest 参数）

```typescript
function sum(...numbers: number[]): number {
  return numbers.reduce((a, b) => a + b, 0)
}
```

---

## 返回值类型

### 基本类型

#### 数值类型

```typescript
// byte - 8位有符号整数 (-128 到 127)
function getByte(): byte {
  return 42
}

// short - 16位有符号整数 (-32,768 到 32,767)
function getShort(): short {
  return 1000
}

// int - 32位有符号整数
function getInt(): int {
  return 2147483647
}

// long - 64位有符号整数
function getLong(): long {
  return 9223372036854775807
}

// float - 32位浮点数 (IEEE 754)
function getFloat(): float {
  return 3.14f
}

// double - 64位浮点数 (IEEE 754)
function getDouble(): double {
  return 3.141592653589793
}

// number - double 的别名
function getNumber(): number {
  return 42.5
}

// bigint - 任意精度整数
function getBigint(): bigint {
  return 12345678901234567890n
}
```

#### 布尔类型

```typescript
function getBoolean(): boolean {
  return true
}
```

#### 字符串类型

```typescript
function getString(): string {
  return "hello"
}

function getMultilineString(): string {
  return `Line 1
Line 2
Line 3`
}
```

#### 字符类型（实验性）

```typescript
// 注意：字符字面量必须使用 c'...' 语法
function getChar(): char {
  return c'A'
}

function getCharEscape(): char {
  return c'\n'  // 换行符
}

function getCharHex(): char {
  return c'\x7F'  // 十六进制
}
```

### void 类型

```typescript
function log(message: string): void {
  console.log(message)
}

function doNothing(): void {
  // 没有返回语句
}
```

### null 和 undefined 类型

```typescript
// null 类型
function getOrNull(): string | null {
  if (Math.random() > 0.5) {
    return "found"
  }
  return null
}

// undefined 类型
function getOrUndefined(): string | undefined {
  if (Math.random() > 0.5) {
    return "found"
  }
  return undefined
}

// null 和 undefined 联合
function getNullable(): string | null | undefined {
  return null
}
```

### never 类型

```typescript
function throwError(message: string): never {
  throw new Error(message)
}

function infiniteLoop(): never {
  while (true) {
    // 永不返回
  }
}
```

### 联合类型

```typescript
// 两个类型的联合
function process(value: number): string | number {
  if (value > 10) {
    return "large"
  }
  return value
}

// 多个类型的联合
function getAny(value: number): string | number | boolean {
  switch (value) {
    case 1: return "one"
    case 2: return 2
    default: return true
  }
}

// 数值类型的联合
function getNumberOrInt(): number | int {
  return 42
}

// 多种数值类型的联合
function getNumeric(): byte | short | int | long | float | double {
  return 3.14
}
```

### 数组类型

```typescript
// 动态数组
function getArray(): number[] {
  return [1, 2, 3]
}

function getStringArray(): string[] {
  return ["a", "b", "c"]
}

function getBooleanArray(): boolean[] {
  return [true, false, true]
}

// 各种数值类型的数组
function getByteArray(): byte[] {
  return [1, 2, 3]
}

function getShortArray(): short[] {
  return [100, 200, 300]
}

function getIntArray(): int[] {
  return [1000, 2000, 3000]
}

function getLongArray(): long[] {
  return [1000000L, 2000000L, 3000000L]
}

function getFloatArray(): float[] {
  return [1.0f, 2.0f, 3.0f]
}

function getDoubleArray(): double[] {
  return [1.1, 2.2, 3.3]
}

function getBigintArray(): bigint[] {
  return [1n, 2n, 3n]
}

// Array<T> 语法
function getAltArray(): Array<number> {
  return [1, 2, 3]
}

// 嵌套数组
function getNestedArray(): number[][] {
  return [[1, 2], [3, 4], [5, 6]]
}

// 联合类型数组
function getUnionArray(): (string | number)[] {
  return [1, "two", 3, "four"]
}
```

### 固定大小数组（实验性）

```typescript
// FixedArray<T> - 性能更好但长度固定
function getFixedArray(): FixedArray<number> {
  let arr: FixedArray<number> = [1, 2, 3]
  return arr
}

function getFixedStringArray(): FixedArray<string> {
  let arr: FixedArray<string> = ["a", "b", "c"]
  return arr
}

// 注意：FixedArray<T> 和 Array<T> 类型不兼容
// 以下函数需要区分使用
function processFixedArray(arr: FixedArray<int>): void {
  console.log(arr.length)
  console.log(arr[0])
  // arr[0] = 5  // OK: 可以修改元素
  // arr.push(4)  // ERROR: FixedArray 没有方法
}
```

### 元组类型

```typescript
// 二元组
function getPair(): [number, string] {
  return [42, "hello"]
}

// 三元组
function getTriple(): [number, string, boolean] {
  return [1, "two", true]
}

// 多元素元组
function getQuartet(): [int, string, boolean, double] {
  return [42, "answer", true, 3.14]
}

// 嵌套元组
function getNestedTuple(): [number, [string, boolean]] {
  return [1, ["nested", true]]
}

// 联合类型元组
function getUnionTuple(): [string | number, boolean | null] {
  return ["hello", null]
}
```

### 只读数组

```typescript
function sum(arr: readonly number[]): number {
  let result: number = 0
  for (let i: int = 0; i < arr.length; i++) {
    result += arr[i]  // OK: 读取
  }
  return result
  // arr[0] = 5  // ERROR: 不能修改
}

function useReadonly(arr: readonly string[]): void {
  console.log(arr[0])  // OK
  // arr.push("new")  // ERROR
}
```

### 对象类型

```typescript
// 简单对象类型
function getPerson(): { name: string, age: number } {
  return { name: "Alice", age: 30 }
}

// 可选属性
function getUser(): { name: string, age?: number } {
  return { name: "Bob" }  // age 是可选的
}

// 只读属性
function getConfig(): { readonly id: number, value: string } {
  return { id: 1, value: "test" }
}

// 多属性对象
function getData(): {
  id: number,
  name: string,
  active: boolean,
  tags: string[]
} {
  return {
    id: 1,
    name: "item",
    active: true,
    tags: ["tag1", "tag2"]
  }
}

// 嵌套对象
function getNested(): { data: { value: number, label: string } } {
  return {
    data: {
      value: 42,
      label: "answer"
    }
  }
}
```

### 接口类型

```typescript
interface Person {
  name: string
  age: number
}

function getPerson(): Person {
  return { name: "Alice", age: 30 }
}

interface User {
  id: number
  name: string
  email?: string  // 可选属性
}

function getUser(): User {
  return { id: 1, name: "Bob" }
}

interface Config {
  readonly apiKey: string
  timeout: number
}

function getConfig(): Config {
  return { apiKey: "secret", timeout: 30000 }
}
```

### 类类型

```typescript
class MyClass {
  field: string = ""

  constructor(value: string) {
    this.field = value
  }
}

function getInstance(): MyClass {
  return new MyClass("test")
}

class Point {
  constructor(public x: number, public y: number) {}
}

function getPoint(): Point {
  return new Point(10, 20)
}
```

### Promise 类型

```typescript
// 基本异步函数
async function fetchData(): Promise<string> {
  return "data"
}

// Promise<T> 各种类型
async function fetchNumber(): Promise<number> {
  return 42
}

async function fetchBoolean(): Promise<boolean> {
  return true
}

async function fetchArray(): Promise<number[]> {
  return [1, 2, 3]
}

async function fetchObject(): Promise<{ id: number, name: string }> {
  return { id: 1, name: "test" }
}

async function fetchPromiseOfPromise(): Promise<Promise<number>> {
  return Promise.resolve(42)
}

async function fetchUnion(): Promise<string | number> {
  return Math.random() > 0.5 ? "hello" : 42
}

async function fetchNull(): Promise<string | null> {
  return null
}
```

### 交集类型

```typescript
interface Named {
  name: string
}

interface Aged {
  age: number
}

// 交集类型 - 必须同时满足所有类型
function getPerson(): Named & Aged {
  return { name: "Alice", age: 30 }
}

// 多个接口的交集
interface Person {
  name: string
}
interface Employable {
  job: string
}
interface Addressable {
  city: string
}

function getEmployee(): Person & Employable & Addressable {
  return {
    name: "Bob",
    job: "developer",
    city: "Beijing"
  }
}
```

### 函数类型

```typescript
// 返回函数类型
function getCallback(): (x: number) => number {
  return (x: number): number => x * 2
}

// 泛型函数类型
function getMapper(): <T, U>(items: T[], fn: (item: T) => U) => U[] {
  return <T, U>(items: T[], fn: (item: T) => U): U[] => items.map(fn)
}

// 多参数函数类型
function getProcessor(): (a: number, b: string) => boolean {
  return (a: number, b: string): boolean => a > 10
}
```

### this 返回类型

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
    return `${this.name} (${this.age})`
  }
}

// 链式调用
let builder = new Builder()
let result = builder.setName("Alice").setAge(30).build()
```

### this 返回类型

```typescript
class Builder {
  public setName(name: string): this {
    return this
  }

  public setAge(age: number): this {
    return this
  }
}
```

---

## 同步函数

### 基本同步函数

```typescript
function add(a: number, b: number): number {
  return a + b
}
```

### 带多语句的同步函数

```typescript
function complexCalculation(a: number, b: number): number {
  let result: number = a + b
  result = result * 2
  return result - 1
}
```

### 带控制流的同步函数

```typescript
function process(value: number): number {
  if (value > 10) {
    return value * 2
  } else if (value > 5) {
    return value
  } else {
    return value / 2
  }
}
```

### 带循环的同步函数

```typescript
function factorial(n: number): number {
  let result: number = 1
  for (let i: int = 2; i <= n; i++) {
    result = result * i
  }
  return result
}
```

---

## 异步函数

### 基本异步函数

```typescript
async function fetchData(url: string): Promise<string> {
  const response = await fetch(url)
  return await response.text()
}
```

### 异步函数调用

```typescript
async function main(): Promise<void> {
  const data: string = await fetchData("https://example.com")
  console.log(data)
}
```

### 异步泛型函数

```typescript
// 基本异步泛型函数
async function fetchAndParse<T>(url: string): Promise<T> {
  const response: string = await fetch(url)
  return JSON.parse(response) as T
}

// 使用示例
interface User {
  id: number
  name: string
}

async function getUser(): Promise<User> {
  return await fetchAndParse<User>("https://api.example.com/user/1")
}

// 多个类型参数的异步泛型函数
async function fetchAndTransform<T, U>(
  url: string,
  transform: (data: T) => U
): Promise<U> {
  const data: T = await fetchAndParse<T>(url)
  return transform(data)
}

// 使用示例
async function getUserName(): Promise<string> {
  return await fetchAndTransform<User, string>(
    "https://api.example.com/user/1",
    (user: User) => user.name
  )
}

// 异步泛型函数带约束
interface Serializable {
  toJSON(): string
}

async function save<T extends Serializable>(data: T): Promise<void> {
  const json: string = data.toJSON()
  await saveToDatabase(json)
}

// 异步泛型函数返回不同类型
async function fetchOrNull<T>(url: string): Promise<T | null> {
  try {
    return await fetchAndParse<T>(url)
  } catch (e: Error) {
    return null
  }
}

// 异步泛型函数返回数组
async function fetchArray<T>(url: string): Promise<T[]> {
  return await fetchAndParse<T[]>(url)
}

// 异步泛型函数处理多个请求
async function fetchMultiple<T>(urls: string[]): Promise<T[]> {
  const results: T[] = []
  for (let url of urls) {
    const data: T = await fetchAndParse<T>(url)
    results.push(data)
  }
  return results
}

// 异步泛型函数带默认类型
async function fetchData<T = string>(url: string): Promise<T> {
  const response: string = await fetch(url)
  return JSON.parse(response) as T
}
```

### 异步函数返回各种类型

```typescript
// 返回数值类型
async function fetchNumber(): Promise<number> {
  return 42
}

async function fetchInt(): Promise<int> {
  return 42
}

async function fetchDouble(): Promise<double> {
  return 3.14
}

// 返回字符串类型
async function fetchString(): Promise<string> {
  return "hello"
}

// 返回布尔类型
async function fetchBoolean(): Promise<boolean> {
  return true
}

// 返回数组类型
async function fetchArray(): Promise<number[]> {
  return [1, 2, 3]
}

async function fetchStringArray(): Promise<string[]> {
  return ["a", "b", "c"]
}

// 返回对象类型
async function fetchObject(): Promise<{ id: number, name: string }> {
  return { id: 1, name: "test" }
}

// 返回接口类型
interface User {
  id: number
  name: string
}

async function fetchUser(): Promise<User> {
  return { id: 1, name: "Alice" }
}

// 返回类类型
class Result {
  data: string = ""
  success: boolean = true
}

async function fetchResult(): Promise<Result> {
  let r = new Result()
  r.data = "loaded"
  return r
}

// 返回联合类型
async function fetchUnion(): Promise<string | number> {
  return Math.random() > 0.5 ? "hello" : 42
}

async function fetchNullable(): Promise<string | null> {
  if (Math.random() > 0.5) {
    return "found"
  }
  return null
}

// 返回元组类型
async function fetchPair(): Promise<[number, string]> {
  return [1, "hello"]
}

// 返回 void
async function doAsyncWork(): Promise<void> {
  await performTask()
}

// 返回 never
async function neverReturns(): Promise<never> {
  throw new Error("This function never returns")
}
```

### TaskPool 并发执行

```typescript
import taskpool from '@ohos.taskpool'

@Concurrent
function heavyTask(data: number): number {
  return data * data
}

async function execute(): Promise<void> {
  let task: taskpool.Task = new taskpool.Task(heavyTask, 42)
  let result: number = await taskpool.execute(task)
  console.log(result)
}
```

### Worker 线程

```typescript
import worker from '@ohos.worker'

let workerInstance: worker.ThreadWorker = new worker.Worker("worker.js")
workerInstance.postMessage({ data: "hello" })
workerInstance.onmessage = (event: MessageEvent) => {
  console.log(event.data)
}
```

---

## 泛型函数

### 基本泛型函数

```typescript
function identity<T>(value: T): T {
  return value
}
```

### 使用泛型函数

```typescript
let num: number = identity<number>(42)
let str: string = identity<string>("hello")
```

### 类型推断

```typescript
function identity<T>(value: T): T {
  return value
}

let num = identity(42)       // 类型推断为 number
let str = identity("hello")  // 类型推断为 string
```

### 泛型约束

```typescript
// 单一约束
interface Printable {
  toString(): string
}

function print<T extends Printable>(item: T): void {
  console.log(item.toString())
}

// 数值类型约束
function processNumber<T extends Number>(value: T): number {
  return value.valueOf()
}

// 上界约束
function getMax<T extends number | string>(a: T, b: T): T {
  return a > b ? a : b
}
```

### 多重约束

```typescript
interface A { methodA(): void }
interface B { methodB(): void }

function combine<T extends A & B>(obj: T): void {
  obj.methodA()
  obj.methodB()
}

interface Named {
  name: string
}

interface Aged {
  age: number
}

function describe<T extends Named & Aged>(person: T): string {
  return `${person.name} is ${person.age} years old`
}
```

### 类型参数默认值

```typescript
function create<T = string>(value?: T): T {
  return value as T
}

create()        // 类型: string
create(42)      // 类型: number
create("hello") // 类型: string

// 多个类型参数的默认值
function pair<T = string, U = number>(first?: T, second?: U): [T, U] {
  return [first as T, second as U]
}
```

### 数组参数的完整类型

```typescript
// 各种数值类型数组
function sumInts(arr: int[]): int {
  let result: int = 0
  for (let i: int = 0; i < arr.length; i++) {
    result += arr[i]
  }
  return result
}

function processBytes(arr: byte[]): byte {
  return arr[0]
}

function processShorts(arr: short[]): short {
  return arr[0]
}

function processLongs(arr: long[]): long {
  return arr[0]
}

function processFloats(arr: float[]): float {
  return arr[0]
}

function processDoubles(arr: double[]): double {
  return arr[0]
}

function processBigints(arr: bigint[]): bigint {
  return arr[0]
}

// 字符串数组
function joinStrings(arr: string[]): string {
  return arr.join(", ")
}

// 布尔数组
function allTrue(arr: boolean[]): boolean {
  return arr.every(b => b)
}

// 混合类型数组
function countStrings(arr: (string | number)[]): int {
  let count: int = 0
  for (let item of arr) {
    if (typeof item === "string") {
      count++
    }
  }
  return count
}
```

### 只读数组参数

```typescript
function sum(arr: readonly number[]): number {
  let result: number = 0
  for (let i: int = 0; i < arr.length; i++) {
    result += arr[i]  // OK: 读取
  }
  return result
  // arr[0] = 5  // ERROR: 不能修改
}

function findFirst(arr: readonly string[]): string | null {
  if (arr.length === 0) {
    return null
  }
  return arr[0]
}
```

### 固定大小数组参数（实验性）

```typescript
function processFixedArray(arr: FixedArray<number>): number {
  let sum: number = 0
  for (let i: int = 0; i < arr.length; i++) {
    sum += arr[i]  // OK: 可以读取
  }
  return sum
  // 注意：FixedArray 没有方法，不能 push/pop
}

function processFixedByteArray(arr: FixedArray<byte>): byte {
  return arr[0]
}

function processFixedStringArray(arr: FixedArray<string>): string {
  return arr[0]
}
```

### 非泛型类中的泛型方法

```typescript
class Util {
  static identity<T>(value: T): T {
    return value
  }
}

let x: number = Util.identity<number>(42)
let y: string = Util.identity("hello")  // 类型推断
```

---

## 函数重载

### 基本函数重载

```typescript
function process(x: number): string
function process(x: string): number
function process(x: number | string): string | number {
  if (typeof x === "number") {
    return x.toString()
  }
  return parseInt(x, 10)
}
```

### 多个重载签名

```typescript
function greet(name: string): string
function greet(names: string[]): string
function greet(nameOrNames: string | string[]): string {
  if (typeof nameOrNames === "string") {
    return `Hello, ${nameOrNames}!`
  }
  return `Hello, ${nameOrNames.join(", ")}!`
}
```

### 类方法重载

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
```

### 构造函数重载

```typescript
class Point {
  constructor(x: number, y: number)
  constructor(coord: [number, number])
  constructor(xOrCoord: number | [number, number], y?: number) {
    // 实现
  }
}
```

---

## 箭头函数（Lambda 表达式）

### 基本语法

```typescript
let add = (a: number, b: number): number => a + b
```

### 单参数（括号可选）

```typescript
let square = (x: number): number => x * x
```

### 无参数

```typescript
let getRandom = (): number => Math.random()
```

### 块体

```typescript
let complex = (x: number): number => {
  let result: number = x * 2
  return result + 1
}
```

### 用作回调

```typescript
let numbers: number[] = [1, 2, 3, 4, 5]
let doubled: number[] = numbers.map((n: number): number => n * 2)
```

### 使用 this

```typescript
class Counter {
  private count: number = 0

  increment(): () => void {
    return (): void => {
      this.count++
      console.log(this.count)
    }
  }
}
```

### 泛型箭头函数

```typescript
let identity = <T>(value: T): T => value

let first = <T>(items: T[]): T => items[0]

let pair = <T, U>(first: T, second: U): [T, U] => [first, second]
```

### 返回各种类型的箭头函数

```typescript
// 数值类型
let returnInt = (): int => 42
let returnDouble = (): double => 3.14
let returnBigint = (): bigint => 123n

// 字符类型
let returnChar = (): char => c'A'

// 数组类型
let returnArray = (): number[] => [1, 2, 3]
let returnStringArray = (): string[] => ["a", "b", "c"]

// 对象类型
let returnObject = (): { id: number, name: string } => ({ id: 1, name: "test" })

// 联合类型
let returnUnion = (): string | number => Math.random() > 0.5 ? "hello" : 42

// Promise 类型
let returnPromise = (): Promise<string> => Promise.resolve("data")

// void 类型
let doNothing = (): void => { console.log("done") }
```

---

## 类方法

### 实例方法

```typescript
class Calculator {
  public add(a: number, b: number): number {
    return a + b
  }
}
```

### 私有方法

```typescript
class MyClass {
  private internalMethod(): void {
    // 私有实现
  }
}
```

### 受保护方法

```typescript
class Parent {
  protected method(): void {
    console.log("protected")
  }
}
```

### 方法重写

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
```

### 调用父类方法

```typescript
class Child extends Parent {
  public method(): void {
    super.method()  // 调用父类方法
  }
}
```

---

## 静态方法

### 基本静态方法

```typescript
class MathUtil {
  public static square(n: number): number {
    return n * n
  }
}

MathUtil.square(5)  // 25
```

### 静态泛型方法

```typescript
class Util {
  public static identity<T>(value: T): T {
    return value
  }
}

let result: number = Util.identity<number>(42)
```

### 私有静态方法

```typescript
class Counter {
  private static count: number = 0

  private static incrementInternal(): void {
    Counter.count++
  }

  public static increment(): void {
    Counter.incrementInternal()
  }
}
```

---

## 抽象方法

### 抽象类中的抽象方法

```typescript
abstract class Shape {
  abstract area(): number  // 必须由子类实现

  public describe(): string {
    return `Area: ${this.area()}`
  }
}
```

### 实现抽象方法

```typescript
class Circle extends Shape {
  constructor(private radius: number) {
    super()
  }

  public area(): number {
    return Math.PI * this.radius * this.radius
  }
}
```

---

## 构造函数

### 基本构造函数

```typescript
class Person {
  private name: string

  constructor(name: string) {
    this.name = name
  }
}
```

### 主构造函数语法

```typescript
class Person {
  constructor(private name: string, public age: number) {}
}
```

### 构造函数重载

```typescript
class Point {
  constructor(x: number, y: number)
  constructor(coord: [number, number])
  constructor(xOrCoord: number | [number, number], y?: number) {
    // 实现
  }
}
```

### 调用父类构造函数

```typescript
class Child extends Parent {
  constructor(name: string) {
    super(name)  // 必须调用 super()
  }
}
```

---

## Getters 和 Setters

### 基本 Getter 和 Setter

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

let p = new Person()
p.name = "Alice"  // setter
console.log(p.name)  // getter
```

### 只读属性（只有 getter）

```typescript
class Circle {
  constructor(private radius: number) {}

  get area(): number {
    return Math.PI * this.radius * this.radius
  }
}
```

### 带验证的 setter

```typescript
class Temperature {
  private _celsius: number = 0

  get celsius(): number {
    return this._celsius
  }

  set celsius(value: number) {
    if (value >= -273.15) {
      this._celsius = value
    }
  }
}
```

---

## 原生函数

### 基本原生函数声明

```typescript
native function nativeApi(): void
```

### 原生函数规则

- 不能有函数体
- 在原生代码中实现

---

## 函数类型

### 基本函数类型

```typescript
type Callback = (data: string) => void

function process(callback: Callback): void {
  callback("data")
}
```

### 泛型函数类型

```typescript
type Mapper<T, U> = (value: T) => U

function map<T, U>(items: T[], mapper: Mapper<T, U>): U[] {
  return items.map(mapper)
}
```

---

## 函数调用表达式

### 基本调用

```typescript
function greet(name: string, greeting: string = "Hello"): string {
  return `${greeting}, ${name}!`
}

greet("Alice")        // "Hello, Alice!"
greet("Bob", "Hi")    // "Hi, Bob!"
```

### 方法调用

```typescript
class Calculator {
  add(a: number, b: number): number {
    return a + b
  }
}

let calc: Calculator = new Calculator()
calc.add(5, 3)  // 8
```

### 展开调用

```typescript
function sum(...numbers: number[]): number {
  return numbers.reduce((a, b) => a + b, 0)
}

let nums: number[] = [1, 2, 3]
sum(...nums)  // 等价于: sum(1, 2, 3)
```

---

## 实验性特性

### 函数重载

⚠️ **状态**：部分实现（`frontend_status: Partly`）

```typescript
function process(x: number): string
function process(x: string): number
function process(x: number | string): string | number {
  if (typeof x === "number") {
    return x.toString()
  }
  return parseInt(x, 10)
}
```

### For-Of 显式类型注解

⚠️ **状态**：实验性

```typescript
for (let element: number of [1, 2, 3]) {
  console.log(element)
}
```

---

## 限制说明

### 不支持的特性

| 特性 | 说明 | 替代方案 |
|------|------|---------|
| `any` / `unknown` 类型 | 禁止使用 | 使用具体类型或联合类型 |
| 调用签名类型 | 对象类型中的调用签名不支持 | 使用类 |
| 构造签名类型 | 对象类型中的构造签名不支持 | 使用接口 |
| `in` 运算符 | 不支持属性检查 | 使用 `instanceof` |
| 解构变量声明 | 不支持 `let [a, b] = arr` | 先声明再赋值 |
| 对象解构 | 不支持 `let {a, b} = obj` | 手动提取属性 |
| 私有 `#` 标识符 | 不支持 `#private` | 使用 `private` 关键字 |
| `Symbol()` API | 不支持 | 使用类成员 |
| 非标识符属性名 | 不支持动态属性名 | 使用类或 Map |

### 类型安全要求

1. **必须使用 `let`**，不支持 `var`
2. **禁止 `any` 和 `unknown`**
3. **所有参数必须明确类型**
4. **返回值必须明确类型（可推断）**
5. **字段必须初始化**

### 结构化类型限制

ArkTS 使用**名义类型**（nominal typing），不支持结构化类型：

```typescript
class T {
  name: string = ""
}
class U {
  name: string = ""
}

// ❌ 编译错误：T 和 U 不兼容
let u: U = new T()

// ✅ 正确：使用接口
interface Nameable {
  name: string
}

class V implements Nameable {
  name: string = ""
}

let v: Nameable = new V()  // OK
```

---

## 函数速查表

### ArkTS 基本类型速查

| 分类 | 类型 | 大小 | 范围 | 示例 |
|------|------|------|------|------|
| **整数** | `byte` | 8位 | -128 到 127 | `function f(): byte { return 42 }` |
| | `short` | 16位 | -32,768 到 32,767 | `function f(): short { return 1000 }` |
| | `int` | 32位 | -2³¹ 到 2³¹-1 | `function f(): int { return 2147483647 }` |
| | `long` | 64位 | -2⁶³ 到 2⁶³-1 | `function f(): long { return 9223372036854775807L }` |
| **浮点数** | `float` | 32位 | IEEE 754 | `function f(): float { return 3.14f }` |
| | `double` | 64位 | IEEE 754 | `function f(): double { return 3.141592653589793 }` |
| | `number` | 64位 | IEEE 754 (double 别名) | `function f(): number { return 42.5 }` |
| **大整数** | `bigint` | 无限 | 任意精度 | `function f(): bigint { return 12345678901234567890n }` |
| **布尔** | `boolean` | - | true/false | `function f(): boolean { return true }` |
| **字符串** | `string` | - | Unicode 文本 | `function f(): string { return "hello" }` |
| **字符** | `char` | 32位 | U+0000 到 U+10FFFF | `function f(): char { return c'A' }` |
| **特殊** | `void` | - | 无返回值 | `function f(): void {}` |
| | `null` | - | 空引用 | `function f(): string \| null { return null }` |
| | `undefined` | - | 未定义 | `function f(): string \| undefined { return undefined }` |
| | `never` | - | 永不返回 | `function f(): never { throw new Error() }` |

### 函数声明模式

| 模式 | 语法 | 示例 |
|------|------|------|
| 同步函数 | `function name(p: T): R {}` | `function add(a: number): number {}` |
| 异步函数 | `async function name(p: T): Promise<R> {}` | `async function fetch(): Promise<string> {}` |
| 泛型函数 | `function name<T>(p: T): T {}` | `function identity<T>(v: T): T {}` |
| 异步泛型函数 | `async function name<T>(p: T): Promise<T> {}` | `async function fetch<T>(u: string): Promise<T> {}` |
| 箭头函数 | `let name = (p: T): R => expr` | `let add = (a: number): number => a + b` |
| 泛型箭头函数 | `let name = <T>(p: T): T => expr` | `let identity = <T>(v: T): T => v` |
| 实例方法 | `class { method(p: T): R {} }` | `class { add(a: number): number {} }` |
| 静态方法 | `class { static method(p: T): R {} }` | `class { static add(a: number): number {} }` |
| 泛型静态方法 | `class { static method<T>(p: T): T {} }` | `class { static identity<T>(v: T): T {} }` |
| 抽象方法 | `abstract method(): R` | `abstract area(): number` |
| Getter | `get name(): Type {}` | `get name(): string {}` |
| Setter | `set name(value: Type) {}` | `set name(value: string) {}` |
| 原生函数 | `native function name(): R` | `native function api(): void` |
| 函数重载 | 多个签名 + 实现 | `function f(x: number): string; f(x: string): number;` |

### 参数模式

| 模式 | 语法 | 说明 |
|------|------|------|
| 必需参数 | `param: Type` | 必须提供 |
| 可选参数 | `param?: Type` | 可省略 |
| 默认参数 | `param: Type = value` | 有默认值 |
| 剩余参数 | `...params: Type[]` | 可变数量 |
| 只读参数 | `param: readonly Type[]` | 不能修改 |
| 泛型参数 | `<T>(param: T): T` | 泛型类型 |
| 泛型约束 | `<T extends Base>(param: T): T` | 类型约束 |
| 多类型参数 | `<T, U>(a: T, b: U)` | 多个泛型 |

### 参数类型速查

| 类型分类 | 类型 | 示例 |
|---------|------|------|
| 整数 | `byte`, `short`, `int`, `long` | `function f(x: int): void` |
| 浮点数 | `float`, `double`, `number` | `function f(x: double): void` |
| 大整数 | `bigint` | `function f(x: bigint): void` |
| 布尔 | `boolean` | `function f(flag: boolean): void` |
| 字符串 | `string` | `function f(text: string): void` |
| 字符 | `char` | `function f(ch: char): void` |
| 数组 | `T[]`, `Array<T>`, `FixedArray<T>` | `function f(arr: number[]): void` |
| 只读数组 | `readonly T[]` | `function f(arr: readonly number[]): void` |
| 元组 | `[T, U]` | `function f(pair: [number, string]): void` |
| 对象 | `{ a: T, b: U }` | `function f(obj: { x: number }): void` |
| 接口 | `Interface` | `function f(user: User): void` |
| 类 | `Class` | `function f(instance: MyClass): void` |
| 联合 | `T \| U` | `function f(value: string \| number): void` |
| 可空 | `T \| null` | `function f(value: string \| null): void` |
| 函数 | `(x: T) => U` | `function f(callback: (x: number) => void): void` |

### 返回值模式

| 模式 | 类型 | 说明 |
|------|------|------|
| void | `void` | 无返回值 |
| 数值类型 | `byte`, `short`, `int`, `long`, `float`, `double`, `number`, `bigint` | 数值 |
| 布尔类型 | `boolean` | true/false |
| 字符串类型 | `string` | 文本 |
| 字符类型 | `char` | 单个字符（实验性） |
| 特殊类型 | `null`, `undefined`, `never` | 特殊用途 |
| 联合类型 | `T \| U` | 多种可能 |
| 数组 | `T[]`, `Array<T>`, `FixedArray<T>` | 数组 |
| 元组 | `[T, U, ...]` | 固定长度数组 |
| 只读数组 | `readonly T[]` | 不可修改数组 |
| 对象 | `{ a: T, b: U }` | 对象字面量 |
| 接口 | `Interface` | 接口类型 |
| 类 | `Class` | 类类型 |
| 交集类型 | `T & U` | 多类型组合 |
| Promise | `Promise<T>` | 异步返回 |
| 函数类型 | `(x: T) => U` | 返回函数 |
| this | `this` | 返回实例 |

---

## 总结

ArkTS 提供了丰富的函数定义方式，包括：

1. **函数参数**：必需、可选、默认、剩余、只读、泛型等
2. **返回值**：基本类型、联合类型、数组、对象、接口、Promise 等
3. **函数类型**：同步、异步、泛型、重载等
4. **函数上下文**：独立函数、类方法、静态方法、抽象方法等
5. **特殊语法**：箭头函数、原生函数、构造函数、Getter/Setter 等

⚠️ **重要提醒**：ArkTS 是独立的静态语言，**不是** TypeScript 的超集。所有代码必须遵循 ArkTS 规范，不能假设 TypeScript 的特性都支持。

**相关文档**：
- [类型系统](./spec/types.md)
- [类声明](./spec/classes.md)
- [泛型](./spec/generics.md)
- [并发](./spec/concurrency.md)
- [实验性特性](./spec/experimental.md)
- [TypeScript 迁移指南](./cookbook/cookbook-recipes.md)

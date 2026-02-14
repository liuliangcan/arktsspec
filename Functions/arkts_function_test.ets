/**
 * ArkTS 函数定义完整测试文件
 * 根据 ArkTS 静态语言规范，测试所有函数定义方式
 */

// ============================================================================
// 1. 函数声明语法 - 基本语法
// ============================================================================

function functionName(param1: string, param2: number): string {
  return param1 + param2.toString()
}

// ============================================================================
// 2. 函数参数类型
// ============================================================================

// 必需参数
function greet(name: string): string {
  return `Hello, ${name}!`
}

// 可选参数
function greetOptional(name: string, greeting?: string): string {
  return `${greeting || "Hello"}, ${name}!`
}

// 默认参数
function greetDefault(name: string, greeting: string = "Hello"): string {
  return `${greeting}, ${name}!`
}

// 联合类型参数
function processUnion(value: string | number): string {
  return value.toString()
}

// 数组类型参数
function sum(numbers: number[]): number {
  let result: number = 0
  for (let num of numbers) {
    result += num
  }
  return result
}

// 元组类型参数
function processPair(pair: [number, string]): string {
  return `${pair[0]}: ${pair[1]}`
}

// 只读参数
function processReadonly(arr: readonly number[]): number {
  console.log(arr[0])  // OK: 读取
  // arr[0] = 5        // ERROR: 只读参数不能修改
  return arr.length
}

// 泛型参数
function identity<T>(value: T): T {
  return value
}

// 基本类型参数 - 各种数值类型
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

// 多个泛型参数
function pair<T, U>(first: T, second: U): [T, U] {
  return [first, second]
}

function triple<T, U, V>(a: T, b: U, c: V): [T, U, V] {
  return [a, b, c]
}

function map<T, U>(items: T[], fn: (item: T) => U): U[] {
  return items.map(fn)
}

// 剩余参数（Rest 参数）
function sumRest(...numbers: number[]): number {
  let result: number = 0
  for (let num of numbers) {
    result += num
  }
  return result
}

// ============================================================================
// 3. 返回值类型
// ============================================================================

// 数值类型返回值
function getByte(): byte {
  return 42
}

function getShort(): short {
  return 1000
}

function getInt(): int {
  return 2147483647
}

function getLong(): long {
  return 9223372036854775807
}

function getFloat(): float {
  return 3.14f
}

function getDouble(): double {
  return 3.141592653589793
}

function getNumber(): number {
  return 42.5
}

function getBigint(): bigint {
  return 12345678901234567890n
}

// 布尔类型
function getBoolean(): boolean {
  return true
}

// 字符串类型
function getString(): string {
  return "hello"
}

function getMultilineString(): string {
  return `Line 1
Line 2
Line 3`
}

// 字符类型（实验性）
function getChar(): char {
  return c'A'
}

function getCharEscape(): char {
  return c'\n'  // 换行符
}

function getCharHex(): char {
  return c'\x7F'  // 十六进制
}

// void 类型
function log(message: string): void {
  console.log(message)
}

function doNothing(): void {
  // 没有返回语句
}

// null 和 undefined 类型
function getOrNull(): string | null {
  if (Math.random() > 0.5) {
    return "found"
  }
  return null
}

function getOrUndefined(): string | undefined {
  if (Math.random() > 0.5) {
    return "found"
  }
  return undefined
}

function getNullable(): string | null | undefined {
  return null
}

// never 类型
function throwError(message: string): never {
  throw new Error(message)
}

function infiniteLoop(): never {
  while (true) {
    // 永不返回
  }
}

// 联合类型
function processReturnUnion(value: number): string | number {
  if (value > 10) {
    return "large"
  }
  return value
}

function getAny(value: number): string | number | boolean {
  switch (value) {
    case 1: return "one"
    case 2: return 2
    default: return true
  }
}

function getNumberOrInt(): number | int {
  return 42
}

function getNumeric(): byte | short | int | long | float | double {
  return 3.14
}

// 数组类型
function getArray(): number[] {
  return [1, 2, 3]
}

function getStringArray(): string[] {
  return ["a", "b", "c"]
}

function getBooleanArray(): boolean[] {
  return [true, false, true]
}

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
  return [1000000, 2000000, 3000000]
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

function getAltArray(): Array<number> {
  return [1, 2, 3]
}

function getNestedArray(): number[][] {
  return [[1, 2], [3, 4], [5, 6]]
}

function getUnionArray(): (string | number)[] {
  return [1, "two", 3, "four"]
}

// 固定大小数组（实验性）
function getFixedArray(): FixedArray<number> {
  let arr: FixedArray<number> = [1, 2, 3]
  return arr
}

function getFixedStringArray(): FixedArray<string> {
  let arr: FixedArray<string> = ["a", "b", "c"]
  return arr
}

function processFixedArray(arr: FixedArray<int>): void {
  console.log(arr.length)
  console.log(arr[0])
  // arr[0] = 5  // OK: 可以修改元素
  // arr.push(4)  // ERROR: FixedArray 没有方法
}

// 元组类型
function getPair(): [number, string] {
  return [42, "hello"]
}

function getTriple(): [number, string, boolean] {
  return [1, "two", true]
}

function getQuartet(): [int, string, boolean, double] {
  return [42, "answer", true, 3.14]
}

function getNestedTuple(): [number, [string, boolean]] {
  return [1, ["nested", true]]
}

function getUnionTuple(): [string | number, boolean | null] {
  return ["hello", null]
}

// 只读数组
function sumReadonly(arr: readonly number[]): number {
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

// 对象类型 - 使用显式接口声明（ArkTS 不支持对象字面量类型）
interface PersonType {
  name: string
  age: number
}

interface UserType {
  name: string
  age?: number
}

interface ConfigType {
  readonly id: number
  value: string
}

interface DataType {
  id: number
  name: string
  active: boolean
  tags: string[]
}

interface NestedDataType {
  value: number
  label: string
}

interface NestedType {
  data: NestedDataType
}

interface ObjectType {
  id: number
  name: string
}

// 对象类型
function getPerson(): PersonType {
  return { name: "Alice", age: 30 }
}

function getUser(): UserType {
  return { name: "Bob" }  // age 是可选的
}

function getConfig(): ConfigType {
  return { id: 1, value: "test" }
}

function getData(): DataType {
  return {
    id: 1,
    name: "item",
    active: true,
    tags: ["tag1", "tag2"]
  }
}

function getNested(): NestedType {
  return {
    data: {
      value: 42,
      label: "answer"
    }
  }
}

// 接口类型
interface PersonInterface {
  name: string
  age: number
}

function getPersonInterface(): PersonInterface {
  return { name: "Alice", age: 30 }
}

interface UserInterface {
  id: number
  name: string
  email?: string  // 可选属性
}

function getUserInterface(): UserInterface {
  return { id: 1, name: "Alice" }
}

function getUserBasic(): UserType {
  return { name: "Bob" }  // age 是可选的
}

interface ConfigInterface {
  readonly apiKey: string
  timeout: number
}

function getConfigInterface(): ConfigInterface {
  return { apiKey: "secret", timeout: 30000 }
}

// 类类型
class MyClass {
  field: string = ""

  constructor(value: string) {
    this.field = value
  }
}

function getInstance(): MyClass {
  return new MyClass("test")
}

class PointClass {
  public x: number = 0
  public y: number = 0

  constructor(x: number, y: number) {
    this.x = x
    this.y = y
  }
}

function getPoint(): PointClass {
  return new PointClass(10, 20)
}

// Promise 类型
async function fetchData(): Promise<string> {
  return "data"
}

async function fetchNumber(): Promise<number> {
  return 42.0
}

async function fetchInt(): Promise<int> {
  return 42
}

async function fetchDouble(): Promise<double> {
  return 3.14
}

async function fetchString(): Promise<string> {
  return "hello"
}

async function fetchBoolean(): Promise<boolean> {
  return true
}

async function fetchArray(): Promise<number[]> {
  return [1.0, 2.0, 3.0]
}

async function fetchStringArray(): Promise<string[]> {
  return ["a", "b", "c"]
}

async function fetchObject(): Promise<ObjectType> {
  return { id: 1, name: "test" }
}

async function fetchPromiseOfPromise(): Promise<number> {
  return Promise.resolve(42.0)
}

async function fetchUnion(): Promise<string | number> {
  return Math.random() > 0.5 ? "hello" : 42.0
}

async function fetchNull(): Promise<string | null> {
  return null
}

// 交集类型 - ArkTS 不支持交集类型，使用继承替代
interface Named {
  name: string
}

interface Aged {
  age: number
}

// 使用继承替代交集类型
interface NamedAged extends Named, Aged {}

function getPersonIntersection(): NamedAged {
  return { name: "Alice", age: 30 }
}

// ArkTS 不支持声明合并，使用不同的接口名称
interface PersonNamedInterface {
  name: string
}

interface Employable {
  job: string
}

interface Addressable {
  city: string
}

// 使用继承替代交集类型
interface Employee extends PersonNamedInterface, Employable, Addressable {}

function getEmployee(): Employee {
  return {
    name: "Bob",
    job: "developer",
    city: "Beijing"
  }
}

// 函数类型
function getCallback(): (x: number) => number {
  return (x: number): number => x * 2
}

// ❌ ArkTS 静态语言不支持：函数返回类型中使用泛型箭头函数
// 错误: Semantic error ESE0017: Only abstract or native methods can't have body.
// TypeScript 允许这种语法，但 ArkTS 不支持
/*
function getMapper(): <T, U>(items: T[], fn: (item: T) => U) => U[] {
  return <T, U>(items: T[], fn: (item: T) => U): U[] => items.map(fn)
}
*/

// ✅ ArkTS 正确写法：使用类型别名
type MapperFunc<T, U> = (items: T[], fn: (item: T) => U) => U[]

function getMapper(): MapperFunc<number, string> {
  return (items: number[], fn: (item: number) => string): string[] => items.map(fn)
}

function getProcessor(): (a: number, b: string) => boolean {
  return (a: number, b: string): boolean => a > 10
}

// this 返回类型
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

// ============================================================================
// 4. 同步函数
// ============================================================================

function add(a: number, b: number): number {
  return a + b
}

function complexCalculation(a: number, b: number): number {
  let result: number = a + b
  result = result * 2
  return result - 1
}

function processSync(value: number): number {
  if (value > 10) {
    return value * 2
  } else if (value > 5) {
    return value
  } else {
    return value / 2
  }
}

function factorial(n: number): number {
  let result: number = 1
  for (let i: int = 2; i <= n; i++) {
    result = result * i
  }
  return result
}

// ============================================================================
// 5. 异步函数
// ============================================================================

async function fetchDataUrl(url: string): Promise<string> {
  // const response = await fetch(url)
  // return await response.text()
  return "mock data"  // 模拟返回
}

async function mainAsync(): Promise<void> {
  const data: string = await fetchDataUrl("https://example.com")
  console.log(data)
}

// 异步泛型函数 
async function fetchAndParse<T>(url: string): Promise<Awaited<T>> {
  // const response: string = await fetch(url)
  // return JSON.parse(response) as T
  // 模拟返回: 抛出未实现错误（因为不能使用 {} as T）
  throw new Error("fetchAndParse not implemented")
}

interface UserInterface2 {
  id: number
  name: string
}

async function fetchUser(): Promise<UserInterface2> {
  return await fetchAndParse<UserInterface2>("https://api.example.com/user1")
}

// 多个类型参数的异步泛型函数
async function fetchAndTransform<T, U>(
  url: string,
  transform: (data: Awaited<T>) => U
): Promise<U> {
  // 移除显式类型注解，让编译器推断 await 的结果类型
  const data = await fetchAndParse<T>(url)
  return transform(data)
}

async function getUserName(): Promise<string> {
  return await fetchAndTransform<UserInterface2, string>(
    "https://api.example.com/user/1",
    (user: UserInterface2) => user.name
  )
}

// 异步泛型函数带约束
interface Serializable {
  toJSON(): string
}

async function save<T extends Serializable>(data: T): Promise<void> {
  const json: string = data.toJSON()
  // await saveToDatabase(json)
  console.log(json)
}

// 异步泛型函数返回不同类型
async function fetchOrNull<T>(url: string): Promise<Awaited<T> | null > {
  try {
    return await fetchAndParse<T>(url)
  } catch (e) {
    console.error(e)
    return null
  }
}

// 异步泛型函数返回数组
async function fetchArrayAsync<T>(url: string): Promise<T[]> {
  return await fetchAndParse<T[]>(url)
}

// 异步泛型函数处理多个请求
async function fetchMultipleAsync<T>(urls: string[]): Promise<Array<Awaited<T>>> {
  let results = [] as Array<Awaited<T>>
  for (let url of urls) {
    const data = await fetchAndParse(url)
    results.push(data)
  }
  return results
}

// 异步泛型函数带默认类型
async function fetchDataDefault<T = string>(url: string): Promise<T> {
  // const response: string = await fetch(url)
  // return JSON.parse(response) as T
  // return {} as T
   throw new Error("fetchAndParse not implemented")
}

// 异步函数返回各种类型
async function fetchNumberAsync(): Promise<number> {
  return 42.0
}

async function fetchDoubleAsync(): Promise<double> {
  return 3.14
}

async function fetchStringAsync(): Promise<string> {
  return "hello"
}

async function fetchBooleanAsync(): Promise<boolean> {
  return true
}

async function fetchArrayAsyncType(): Promise<number[]> {
  return [1.0, 2.0, 3.0]
}

async function fetchObjectAsync(): Promise<ObjectType> {
  return { id: 1, name: "test" }
}

class ResultClass {
  data: string = ""
  success: boolean = true
}

async function fetchResult(): Promise<ResultClass> {
  let r = new ResultClass()
  r.data = "loaded"
  return r
}

async function fetchUnionAsync(): Promise<string | number> {
  return Math.random() > 0.5 ? "hello" : 42.0
}

async function fetchNullableAsync(): Promise<string | null> {
  if (Math.random() > 0.5) {
    return "found"
  }
  return null
}

// async function fetchPairAsync(): Promise<[number, string]> {
//   return [1, "hello"]
// }

async function doAsyncWork(): Promise<void> {
  // await performTask()
  console.log("work done")
}

async function neverReturnsAsync(): Promise<never> {
  throw new Error("This function never returns")
}

// ============================================================================
// 6. 泛型函数
// ============================================================================

function identityFunction<T>(value: T): T {
  return value
}

// 类型推断
function testTypeInference(): void {
  let num = identityFunction(42)       // 类型推断为 number
  let str = identityFunction("hello")  // 类型推断为 string
}

// 泛型约束
interface Printable {
  toString(): string
}

function print<T extends Printable>(item: T): void {
  console.log(item.toString())
}

function processNumberGen<T extends Number>(value: T): number {
  return value.valueOf()
}

// function getMax<T extends number | string>(a: T, b: T): T {
//   return a > b ? a : b
// }

// 多重约束 - ArkTS 不支持交集类型，使用继承替代
interface AInterface { methodA(): void }
interface BInterface { methodB(): void }

// 使用继承替代交集类型
interface ABInterface extends AInterface, BInterface {}

function combine<T extends ABInterface>(obj: T): void {
  obj.methodA()
  obj.methodB()
}

interface NamedInterface {
  name: string
}

interface AgedInterface {
  age: number
}

// 使用继承替代交集类型
interface NamedAgedInterface extends NamedInterface, AgedInterface {}

function describe<T extends NamedAgedInterface>(person: T): string {
  return `${person.name} is ${person.age} years old`
}

// 类型参数默认值
function create<T = string>(value?: T): T {
  return value as T
}

function pairDefault<T = string, U = number>(first?: T, second?: U): [T, U] {
  return [first as T, second as U]
}

// 数组参数的完整类型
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

function joinStrings(arr: string[]): string {
  return arr.join(", ")
}

function allTrue(arr: boolean[]): boolean {
  return arr.every(b => b)
}

function countStrings(arr: (string | number)[]): int {
  let count: int = 0
  for (let item of arr) {
    if (typeof item === "string") {
      count++
    }
  }
  return count
}

function findFirst(arr: readonly string[]): string | null {
  if (arr.length === 0) {
    return null
  }
  return arr[0]
}

function processFixedArrayGen(arr: FixedArray<number>): number {
  let sum: number = 0
  for (let i: int = 0; i < arr.length; i++) {
    sum += arr[i]  // OK: 可以读取
  }
  return sum
}

function processFixedByteArray(arr: FixedArray<byte>): byte {
  return arr[0]
}

function processFixedStringArray(arr: FixedArray<string>): string {
  return arr[0]
}

// 非泛型类中的泛型方法
class Util {
  static identityStatic<T>(value: T): T {
    return value
  }
}

// ============================================================================
// 7. 函数重载（实验性）
// ============================================================================

// 使用 overload 关键字显式声明重载

function convertNumberToString(n: number): string {
  return n.toString()
}
function convertStringToNumber(s: string): number {
  return parseInt(s, 10)
}
overload process {convertNumberToString, convertStringToNumber}



// 函数重载 - 使用 overload 关键字声明重载
function greetSingle(name: string): string {
  return `Hello, ${name}!`
}

function greetMultiple(names: string[]): string {
  return `Hello, ${names.join(", ")}!`
}

overload greetFlexible { greetSingle, greetMultiple }

// ============================================================================
// 8. 箭头函数（Lambda 表达式）
// ============================================================================

let addArrow = (a: number, b: number): number => a + b

let square = (x: number): number => x * x

let getRandom = (): number => Math.random()

let complex = (x: number): number => {
  let result: number = x * 2
  return result + 1
}

// 用作回调
function testArrowCallback(): void {
  let numbers: number[] = [1, 2, 3, 4, 5]
  let doubled: number[] = numbers.map((n: number): number => n * 2)
  console.log(doubled)
}

// 使用 this
class Counter {
  private count: number = 0

  // ❌ ArkTS 静态语言不支持：方法返回类型中使用箭头函数类型
  // 错误: Semantic error ESE0017: Only abstract or native methods can't have body.
  /*
  increment(): () => void {
    return (): void => {
      this.count++
      console.log(this.count)
    }
  }
  */

  // ✅ ArkTS 正确写法：使用类型别名
  increment(): SimpleCallback {
    return (): void => {
      this.count++
      console.log(this.count)
    }
  }
}

// 定义回调类型
type SimpleCallback = () => void

// 泛型箭头函数 - ArkTS 不支持 Generic lambda expressions (ESY12842)
// let identityArrow = <T>(value: T): T => value
//
// let firstArrow = <T>(items: T[]): T => items[0]
//
// let pairArrow = <T, U>(first: T, second: U): [T, U] => [first, second]

// 返回各种类型的箭头函数
let returnIntArrow = (): int => 42
let returnDoubleArrow = (): double => 3.14
let returnBigintArrow = (): bigint => 123n
let returnCharArrow = (): char => c'A'
let returnArrayArrow = (): number[] => [1, 2, 3]
let returnStringArrayArrow = (): string[] => ["a", "b", "c"]
let returnObjectArrow = (): ObjectType => ({ id: 1, name: "test" })
let returnUnionArrow = (): string | number => Math.random() > 0.5 ? "hello" : 42.0
let returnPromiseArrow = (): Promise<string> => Promise.resolve("data")
let doNothingArrow = (): void => { console.log("done") }

// ============================================================================
// 9. 类方法
// ============================================================================

class Calculator {
  public add(a: number, b: number): number {
    return a + b
  }
}

class MyClassMethods {
  private internalMethod(): void {
    // 私有实现
    console.log("internal")
  }
}

class ParentClass {
  protected method(): void {
    console.log("protected")
  }
}

// 方法重写
class ParentOverride {
  public method(): string {
    return "parent"
  }
}

class ChildOverride extends ParentOverride {
  public override method(): string {
    return super.method() + " overridden"
  }
}

// 调用父类方法
class Child extends ParentClass {
  public callParentMethod(): void {
    super.method()  // 调用父类方法
  }
}

// ============================================================================
// 10. 静态方法
// ============================================================================

class MathUtil {
  public static square(n: number): number {
    return n * n
  }
}

class UtilStatic {
  public static identity<T>(value: T): T {
    return value
  }
}

class CounterStatic {
  private static count: number = 0

  private static incrementInternal(): void {
    CounterStatic.count++
  }

  public static increment(): void {
    CounterStatic.incrementInternal()
  }

  public static getCount(): number {
    return CounterStatic.count
  }
}

// ============================================================================
// 11. 抽象方法
// ============================================================================

abstract class Shape {
  abstract area(): number  // 必须由子类实现

  public describe(): string {
    return `Area: ${this.area()}`
  }
}

class Circle extends Shape {
  private radius: number = 0

  constructor(radius: number) {
    super()
    this.radius = radius
  }

  public area(): number {
    return Math.PI * this.radius * this.radius
  }
}

// ============================================================================
// 12. 构造函数
// ============================================================================

class PersonConstructor {
  private name: string

  constructor(name: string) {
    this.name = name
  }
}

class PersonPrimary {
  private name: string = ""
  public age: number = 0

  constructor(name: string, age: number) {
    this.name = name
    this.age = age
  }
}

// 构造函数重载 - ArkTS 需要给每个构造函数命名
class PointOverload {
  private x: number = 0
  private y: number = 0

  constructor fromXY(x: number, y: number) {
    this.x = x
    this.y = y
  }

  constructor fromCoord(coord: [number, number]) {
    this.x = coord[0]
    this.y = coord[1]
  }

  overload constructor { fromXY, fromCoord }
}

// 调用父类构造函数
class ChildConstructor extends ParentOverride {
  constructor() {
    super()  // 必须调用 super()
  }
}

// ============================================================================
// 13. Getters 和 Setters
// ============================================================================

class PersonGetterSetter {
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

class CircleGetter {
  private radius: number = 0

  constructor(radius: number) {
    this.radius = radius
  }

  get area(): number {
    return Math.PI * this.radius * this.radius
  }
}

class TemperatureSetter {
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

// ============================================================================
// 14. 原生函数
// ============================================================================

// 原生函数不能有函数体，在原生代码中实现
// native function nativeApi(): void

// ============================================================================
// 15. 函数类型
// ============================================================================

type Callback = (data: string) => void

function processCallback(callback: Callback): void {
  callback("data")
}

type Mapper<T, U> = (value: T) => U

function mapFunction<T, U>(items: T[], mapper: Mapper<T, U>): U[] {
  return items.map(mapper)
}

// ============================================================================
// 16. 函数调用表达式
// ============================================================================

function testGreet(name: string, greeting: string = "Hello"): string {
  return `${greeting}, ${name}!`
}

// ============================================================================
// 17. 实验性特性 - For-Of 显式类型注解
// ============================================================================

function testForOfExplicitType(): void {
  for (let element: number of [1, 2, 3]) {
    console.log(element)
  }
}

// ============================================================================
// 测试主函数
// ============================================================================

export function runAllTests(): void {
  // 测试基本函数
  console.log(functionName("Hello", 42))

  // 测试参数类型
  console.log(greet("Alice"))
  console.log(processUnion(42))
  console.log(sum([1, 2, 3]))

  // 测试返回值类型
  console.log(getByte())
  console.log(getShort())
  console.log(getInt())
  console.log(getLong())
  console.log(getFloat())
  console.log(getDouble())
  console.log(getNumber())
  console.log(getBigint())
  console.log(getBoolean())
  console.log(getString())
  console.log(getChar())
  console.log(getArray())
  console.log(getStringArray())
  console.log(getPair())

  // 测试同步函数
  console.log(add(1, 2))
  console.log(complexCalculation(1, 2))
  console.log(factorial(5))

  // 测试泛型函数
  console.log(identityFunction(42))
  console.log(pair(1, "hello"))

  // 测试箭头函数
  console.log(addArrow(1, 2))
  console.log(square(5))
  console.log(returnIntArrow())
  console.log(returnDoubleArrow())

  // 测试类方法
  let calc: Calculator = new Calculator()
  console.log(calc.add(5, 3))

  // 测试静态方法
  console.log(MathUtil.square(5))
  console.log(UtilStatic.identity<number>(42))

  // 测试静态计数器
  CounterStatic.increment()
  CounterStatic.increment()
  console.log(CounterStatic.getCount())

  // 测试 Getter/Setter
  let p = new PersonGetterSetter()
  p.name = "Alice"
  console.log(p.name)

  // 测试 Circle
  let circle = new CircleGetter(5)
  console.log(circle.area)

  // 测试 Temperature
  let temp = new TemperatureSetter()
  temp.celsius = 25
  console.log(temp.celsius)

  // 测试 Builder
  let builder = new Builder()
  let result = builder.setName("Alice").setAge(30).build()
  console.log(result)

  // 测试抽象类
  let shape: Circle = new Circle(5)
  console.log(shape.area())
  console.log(shape.describe())

  // 测试函数类型
  processCallback((data: string): void => {
    console.log(data)
  })

  // 使用浮点字面量确保数组被推断为 number[] (double[]), 而非 int[]
  console.log(mapFunction([1.0, 2.0, 3.0], (x: number): number => x * 2))

  // 测试构造函数
  let person = new PersonConstructor("Alice")
  let personPrimary = new PersonPrimary("Bob", 30)

  // 测试类
  let myClass = new MyClass("test")
  let point = new PointClass(10, 20)

  // 测试箭头回调
  testArrowCallback()

  // 测试计数器
  let counter = new Counter()
  let incrementFn = counter.increment()
  incrementFn()
  incrementFn()

  // 测试方法重写
  let child = new ChildOverride()
  console.log(child.method())

  // 测试函数重载
  console.log(process(42))
  console.log(process("hello"))
  console.log(greet("Alice"))
  console.log(greetFlexible(["Alice", "Bob"]))

  // 测试实验性 for-of
  testForOfExplicitType()
}

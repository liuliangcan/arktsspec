/**
 * ArkTS 默认参数完整测试文件
 * 根据 ArkTS 静态语言规范，测试所有默认参数的使用方式
 */

// ============================================================================
// 1. 基本默认参数 - 数值类型
// ============================================================================

// 整数默认参数
function greetWithDefault(name: string, count: int = 1): string {
  return `Hello ${name}, count: ${count}`
}

// byte 默认参数
function processByteValue(value: byte, offset: byte = 0): byte {
  return (value + offset).toByte()
}

// short 默认参数
function processShortValue(value: short, offset: short = 0): short {
  return (value + offset).toShort()
}

// int 默认参数
function processIntValue(value: int, multiplier: int = 1): int {
  return value * multiplier
}

// long 默认参数
function processLongValue(value: long, multiplier: long = 1): long {
  return value * multiplier
}

// ============================================================================
// 2. 浮点数默认参数
// ============================================================================

// float 默认参数（需要 f 后缀）
function processFloatValue(value: float, precision: float = 0.001f): float {
  return value + precision
}

// double 默认参数
function processDoubleValue(value: double, precision: double = 0.0001): double {
  return value + precision
}

// number 默认参数
function processNumberValue(value: number, scale: number = 1.0): number {
  return value * scale
}

// bigint 默认参数
function processBigintValue(value: bigint, offset: bigint = 0n): bigint {
  return value + offset
}

// ============================================================================
// 3. 布尔和字符默认参数
// ============================================================================

// boolean 默认参数
function processBoolean(value: number, enabled: boolean = true): number {
  return enabled ? value : 0
}

// char 默认参数（使用 c'...' 语法）
function processCharValue(prefix: char, suffix: char = c'\0'): string {
  return `${prefix}${suffix}`
}

// ============================================================================
// 4. 字符串默认参数
// ============================================================================

// 简单字符串默认参数
function sayHello(name: string, greeting: string = "Hello"): string {
  return `${greeting}, ${name}!`
}

// 多行字符串默认参数
function formatMessage(content: string, footer: string = `Best regards
The Team`): string {
  return `${content}\n\n${footer}`
}

// ============================================================================
// 5. 数组默认参数 - 使用联合类型处理空数组
// ============================================================================

// ============================================================================
// 5.1 基本数值类型数组默认参数
// ============================================================================

// byte 数组默认参数
function sumBytes(values: byte[] | undefined = undefined): byte {
  let nums: byte[] = values === undefined ? [] : values
  let result: byte = 0
  for (let num of nums) {
    result = (result + num).toByte()
  }
  return result
}

function findFirstByte(values: byte[] | undefined = undefined): byte {
  return values === undefined || values.length === 0 ? 0 as byte : values[0]
}

// short 数组默认参数
function sumShorts(values: short[] | undefined = undefined): short {
  let nums: short[] = values === undefined ? [] : values
  let result: short = 0
  for (let num of nums) {
    result = (result + num).toShort()
  }
  return result
}

function averageShorts(values: short[] | undefined = undefined): short {
  if (values === undefined || values.length === 0) {
    return 0 as short
  }
  let sum: short = 0
  for (let v of values) {
    sum += v
  }
  return (sum / values.length).toShort()
}

// int 数组默认参数
function sumInts(values: int[] | undefined = undefined): int {
  let nums: int[] = values === undefined ? [] : values
  let result: int = 0
  for (let num of nums) {
    result = (result + num).toInt()
  }
  return result
}

function findMaxInt(values: int[] | undefined = undefined): int {
  if (values === undefined || values.length === 0) {
    return 0
  }
  let max: int = values[0]
  for (let v of values) {
    if (values === undefined ||v > max) {
      max = v
    }
  }
  return max
}

function findMinInt(values: int[] | undefined = undefined): int {
  if (values === undefined || values.length === 0) {
    return 0
  }
  let min: int = values[0]
  for (let v of values) {
    if (values === undefined ||v < min) {
      min = v
    }
  }
  return min
}

// long 数组默认参数
function sumLongs(values: long[] | undefined = undefined): long {
  let nums: long[] = values === undefined ? [] : values
  let result: long = 0
  for (let num of nums) {
    result = (result + num).toLong()
  }
  return result
}

function findFirstLong(values: long[] | undefined = undefined): long {
  return values === undefined || values.length === 0 ? 0 : values[0]
}

// ============================================================================
// 5.2 浮点数类型数组默认参数
// ============================================================================

// float 数组默认参数
function sumFloats(values: float[] | undefined = undefined): float {
  let nums: float[] = values === undefined ? [] : values
  let result: float = 0.0f
  for (let num of nums) {
    result = (result + num).toFloat()
  }
  return result
}

function averageFloats(values: float[] | undefined = undefined): float {
  if (values === undefined || values.length === 0) {
    return 0.0f
  }
  let sum: float = 0.0f
  for (let v of values) {
    sum = (sum + v).toFloat()
  }
  return (sum / values.length).toFloat()
}

// double 数组默认参数
function sumDoubles(values: double[] | undefined = undefined): double {
  let nums: double[] = values === undefined ? [] : values
  let result: double = 0.0
  for (let num of nums) {
    result += num
  }
  return result
}

function sumNumbers(values: number[] | undefined = undefined): number {
  let nums: number[] = values === undefined ? [] : values
  let result: number = 0
  for (let num of nums) {
    result += num
  }
  return result
}

function averageNumbers(values: number[] | undefined = undefined): number {
  if (values === undefined || values.length === 0) {
    return 0
  }
  let sum: number = 0
  for (let v of values) {
    sum += v
  }
  return sum / values.length
}

// ============================================================================
// 5.3 bigint 数组默认参数
// ============================================================================

function sumBigints(values: bigint[] | undefined = undefined): bigint {
  let nums: bigint[] = values === undefined ? [] : values
  let result: bigint = 0n
  for (let num of nums) {
    result = (result + num)
  }
  return result
}

function maxBigint(values: bigint[] | undefined = undefined): bigint {
  if (values === undefined || values.length === 0) {
    return 0n
  }
  let max: bigint = values[0]
  for (let v of values) {
    if (values === undefined ||v > max) {
      max = v
    }
  }
  return max
}

// ============================================================================
// 5.4 字符串数组默认参数
// ============================================================================

function joinStrings(values: string[] | undefined = undefined, separator: string = ", "): string {
  let arr: string[] = values === undefined ? [] : values
  return arr.join(separator)
}

function findFirst(values: readonly string[] | undefined = undefined): string | null {
  let arr: readonly string[] = values === undefined ? [] : values
  return arr.length > 0 ? arr[0] : null
}

function findLast(values: string[] | undefined = undefined): string | null {
  if (values === undefined || values.length === 0) {
    return null
  }
  return values[values.length - 1]
}

function concatStrings(values: string[] = [""]): string {
  let arr: string[] = values === undefined ? [] : values
  let result: string = ""
  for (let s of arr) {
    result += s
  }
  return result
}

// ============================================================================
// 5.5 布尔数组默认参数
// ============================================================================

function allTrue(values: boolean[] | undefined = undefined): boolean {
  if (values === undefined || values.length === 0) {
    return true
  }
  for (let v of values) {
    if (values === undefined ||!v) {
      return false
    }
  }
  return true
}

function anyTrue(values: boolean[] | undefined = undefined): boolean {
  if (values === undefined || values.length === 0) {
    return false
  }
  for (let v of values) {
    if (values === undefined ||v) {
      return true
    }
  }
  return false
}

function countTrue(values: boolean[] | undefined = undefined): int {
  if (values === undefined || values.length === 0) {
    return 0
  }
  let count: int = 0
  for (let v of values) {
    if (values === undefined ||v) {
      count++
    }
  }
  return count
}

// ============================================================================
// 5.6 字符数组默认参数
// ============================================================================

function joinChars(values: char[] | undefined = undefined): string {
  let arr: char[] = values === undefined ? [] : values
  let result: string = ""
  for (let c of arr) {
    result += c
  }
  return result
}

function reverseChars(values: char[] | undefined = undefined): char[] {
  if (values === undefined || values.length === 0) {
    return []
  }
  let result: char[] = []
  for (let i: int = values.length - 1; i >= 0; i--) {
    result.push(values[i])
  }
  return result
}

function findFirstChar(values: char[] | undefined = undefined): char | null {
  if (values === undefined || values.length === 0) {
    return null
  }
  return values[0]
}

// ============================================================================
// 5.7 联合类型数组默认参数
// ============================================================================

function joinUnion(values: (string | number)[] | undefined = undefined, separator: string = ", "): string {
  let arr: (string | number)[] = values === undefined ? [] : values
  let result: string = ""
  for (let i: int = 0; i < arr.length; i++) {
    if (values === undefined ||i > 0) {
      result += separator
    }
    result += arr[i].toString()
  }
  return result
}

function countStringsInUnion(values: (string | number)[] | undefined = undefined): int {
  if (values === undefined || values.length === 0) {
    return 0
  }
  let count: int = 0
  for (let v of values) {
    if (values === undefined ||typeof v === "string") {
      count++
    }
  }
  return count
}

function countNumbersInUnion(values: (string | number)[] | undefined = undefined): int {
  if (values === undefined || values.length === 0) {
    return 0
  }
  let count: int = 0
  for (let v of values) {
    if (values === undefined ||typeof v === "number") {
      count++
    }
  }
  return count
}

// ============================================================================
// 5.8 可空类型数组默认参数
// ============================================================================

function sumNullable(values: (number | null)[] | undefined = undefined): number {
  if (values === undefined || values.length === 0) {
    return 0
  }
  let sum: number = 0
  for (let v of values) {
    if (v !== null) {
      sum += v
    }
  }
  return sum
}

function filterNulls(values: (string | null)[] | undefined = undefined): string[] {
  if (values === undefined || values.length === 0) {
    return []
  }
  let result: string[] = []
  for (let v of values) {
    if (v !== null) {
      result.push(v)
    }
  }
  return result
}

// ============================================================================
// 5.9 嵌套数组默认参数（二维数组）
// ============================================================================

function flatten2D(values: number[][] | undefined = undefined): number[] {
  if (values === undefined || values.length === 0) {
    return []
  }
  let result: number[] = []
  for (let arr of values) {
    for (let v of arr) {
      result.push(v)
    }
  }
  return result
}

function sum2D(values: int[][] | undefined = undefined): int {
  if (values === undefined || values.length === 0) {
    return 0
  }
  let sum: int = 0
  for (let arr of values) {
    for (let v of arr) {
      sum = (sum + v).toInt()
    }
  }
  return sum
}

function flatten2DString(values: string[][] | undefined = undefined): string[] {
  if (values === undefined || values.length === 0) {
    return []
  }
  let result: string[] = []
  for (let arr of values) {
    for (let v of arr) {
      result.push(v)
    }
  }
  return result
}

// ============================================================================
// 5.10 只读数组默认参数
// ============================================================================

function sumReadonly(values: readonly int[] | undefined = undefined): number {
  if (values === undefined || values.length === 0) {
    return 0
  }
  let sum: number = 0
  for (let v of values) {
    sum += v
  }
  return sum
}

function findFirstReadonly(values: readonly string[] | undefined = undefined): string | null {
  let arr: readonly string[] = values === undefined ? [] : values
  return arr.length > 0 ? arr[0] : null
}

function getLastReadonly(values: readonly int[] | undefined = undefined): int {
  if (values === undefined || values.length === 0) {
    return 0
  }
  return values[values.length - 1]
}

// ============================================================================
// 5.11 FixedArray 默认参数（实验性）
// ============================================================================

function sumFixedArray(values: FixedArray<number> | undefined = undefined): number {
  if (values === undefined || values.length === 0) {
    return 0
  }
  let sum: number = 0
  for (let i: int = 0; i < values.length; i++) {
    sum = (sum + values[i])
  }
  return sum
}

function getFirstFixed(values: FixedArray<string> | undefined = undefined): string {
  if (values === undefined || values.length === 0) {
    return ""
  }
  return values[0]
}

function sumFixedBytes(values: FixedArray<byte> | undefined = undefined): byte {
  if (values === undefined || values.length === 0) {
    return 0 as byte
  }
  let sum: byte = 0
  for (let i: int = 0; i < values.length; i++) {
    sum = (sum + values[i]).toByte()
  }
  return sum
}

function sumFixedInts(values: FixedArray<int> | undefined = undefined): int {
  if (values === undefined || values.length === 0) {
    return 0
  }
  let sum: int = 0
  for (let i: int = 0; i < values.length; i++) {
    sum = (sum + values[i]).toInt()
  }
  return sum
}

// ============================================================================
// 5.12 元素为自定义类型的数组默认参数
// ============================================================================

interface User {
  id: int
  name: string
  active: boolean
}

function findUserById(users: User[] | undefined = undefined, id: int = 0): User | null {
  if (users === undefined || users.length === 0) {
    return null
  }
  for (let user of users) {
    if (user.id === id) {
      return user
    }
  }
  return null
}

function getActiveUsers(users: User[] | undefined = undefined): User[] {
  if (users === undefined || users.length === 0) {
    return []
  }
  let result: User[] = []
  for (let user of users) {
    if (user.active) {
      result.push(user)
    }
  }
  return result
}

function getUserNames(users: User[] | undefined = undefined): string[] {
  if (users === undefined || users.length === 0) {
    return []
  }
  let result: string[] = []
  for (let user of users) {
    result.push(user.name)
  }
  return result
}

// ============================================================================
// 5.13 可变参数（Rest 参数）与默认参数
// ============================================================================

function sumWithDefault(first: number, ...rest: number[]): number {
  let sum: number = first
  for (let num of rest) {
    sum += num
  }
  return sum
}

function multiplyWithDefault(base: number = 1, ...factors: number[]): number {
  let result: number = base
  for (let f of factors) {
    result *= f
  }
  return result
}

function joinWithDefault(separator: string = ", ", ...parts: string[]): string {
  return parts.join(separator)
}

// ============================================================================
// 6. 对象类型默认参数 - 使用联合类型
// ============================================================================

interface Point {
  x: number
  y: number
}

// 接口类型默认参数（使用联合类型）
function createPoint(x: number, y: number, origin: Point | undefined = undefined): Point {
  if (origin === undefined) {
    return { x: x, y: y }
  }
  return { x: x + origin.x, y: y + origin.y }
}

// ============================================================================
// 7. 联合类型默认参数
// ============================================================================

function processUnion(value: string | number, separator: string | number = ", "): string {
  if (typeof separator === "string") {
    return `${value}${separator}${value}`
  }
  return `${value} ${separator} ${value}`
}

function printValue(value: string | number, enabled: boolean | string = true): void {
  console.log(`${enabled}: ${value}`)
}

// ============================================================================
// 8. 可选参数与默认参数的关系
// ============================================================================

// 可选参数（?）不能有默认值，使用联合类型
function optionalParam(a: string, b?: string): string {
  return b === undefined ? a : a + b
}

// 必选参数在前，带默认值的参数在后
function mixedParams(required: string, withDefault: string = "default"): string {
  return `${required}-${withDefault}`
}

// 多个默认参数
function multipleDefaults(a: string = "A", b: string = "B", c: string = "C"): string {
  return `${a}-${b}-${c}`
}

// 混合：必选 + 默认 + 必选 + 默认  [arkts_default_parameters_test.ets:675:3] 
// function complexMix(
//   required1: string,
//   optional1: string = "opt1",
//   required2: number,              //Syntax error ESY0219: A required parameter cannot follow an optional parameter.
//   optional2: number = 0
// ): string {
//   return `${required1}:${optional1}:${required2}:${optional2}`
// }

// ============================================================================
// 9. 函数类型默认参数
// ============================================================================

// 回调类型
type StringCallback = (s: string) => void

function processData(data: string, callback: StringCallback | undefined = undefined): void {
  if (callback === undefined) {
    console.log(data)
  } else {
    callback(data)
  }
}

// 函数返回类型
function getProcessor(mode: string, defaultValue: (x: number) => number = (x: number): number => x * 2): (x: number) => number {
  return defaultValue
}

// ============================================================================
// 10. 泛型函数默认参数
// ============================================================================

// 基本泛型函数
function identity<T>(value: T, fallback: T | undefined = undefined): T {
  return fallback === undefined ? value : fallback
}

// 多个类型参数
function pair<T, U>(first: T, second: U, defaultSecond: U | undefined = undefined): [T, U] {
  return [first, defaultSecond === undefined ? second : defaultSecond]
}

// 带约束的泛型函数
interface Displayable {
  toString(): string
}

function display<T extends Displayable>(item: T, prefix: string = "Value: "): string {
  return prefix + item.toString()
}

// ============================================================================
// 11. 箭头函数（Lambda 表达式）默认参数
// ============================================================================

let arrowWithDefault = (x: number, y: number = 0): number => x + y

let arrowStringDefault = (name: string, greeting: string = "Hi"): string => `${greeting}, ${name}`

let arrowMultipleDefaults = (a: int = 1, b: int = 2, c: int = 3): int => a + b + c

let arrowComplexDefault = (
  required: string,
  optional: string = "default",
  enabled: boolean = true
): string => {
  return enabled ? `${required}:${optional}` : required
}

// 11.1 箭头函数 - 数组默认参数

// 整数数组默认参数
let arrowSumInts = (values: int[] | undefined = undefined): int => {
  if (values === undefined || values.length === 0) {
    return 0
  }
  let result: int = 0
  for (let v of values) {
    result = (result + v).toInt()
  }
  return result
}

// 浮点数数组默认参数
let arrowSumFloats = (values: float[] | undefined = [1.0f, 2.0f, 3.0f]): float => {
  if (values === undefined || values.length === 0) {
    return 0.0f
  }
  let result: float = 0.0f
  for (let v of values) {
    result = (result + v).toFloat()
  }
  return result
}

// 数字数组默认参数
let arrowAverageNumbers = (values: number[] | undefined = undefined): number => {
  if (values === undefined || values.length === 0) {
    return 0
  }
  let sum: number = 0
  for (let v of values) {
    sum += v
  }
  return sum / values.length
}

// 字符串数组默认参数
let arrowJoinStrings = (values: string[] | undefined = undefined, separator: string = ", "): string => {
  let arr: string[] = values === undefined ? [] : values
  return arr.join(separator)
}

// 字符串数组拼接
let arrowConcatStrings = (values: string[] | undefined = undefined): string => {
  let arr: string[] = values === undefined ? [] : values
  let result: string = ""
  for (let s of arr) {
    result += s
  }
  return result
}

// 只读字符串数组默认参数
let arrowFindFirstString = (values: readonly string[] | undefined = undefined): string | null => {
  let arr: readonly string[] = values === undefined ? [] : values
  return arr.length > 0 ? arr[0] : null
}

// 布尔数组默认参数
let arrowAllTrue = (values: boolean[] | undefined = undefined): boolean => {
  if (values === undefined || values.length === 0) {
    return true
  }
  for (let v of values) {
    if (values === undefined ||!v) {
      return false
    }
  }
  return true
}

// 字符数组默认参数
let arrowJoinChars = (values: char[] | undefined = undefined): string => {
  let arr: char[] = values === undefined ? [] : values
  let result: string = ""
  for (let c of arr) {
    result += c
  }
  return result
}

// 联合类型数组默认参数
let arrowJoinUnion = (values: (string | number)[] | undefined = undefined, separator: string = ", "): string => {
  let arr: (string | number)[] = values === undefined ? [] : values
  let result: string = ""
  for (let i: int = 0; i < arr.length; i++) {
    if (values === undefined ||i > 0) {
      result += separator
    }
    result += arr[i].toString()
  }
  return result
}

// bigint 数组默认参数
let arrowSumBigints = (values: bigint[] | undefined = undefined): bigint => {
  if (values === undefined || values.length === 0) {
    return 0n
  }
  let result: bigint = 0n
  for (let v of values) {
    result = result + v
  }
  return result
}

// 二维数组默认参数
let arrowFlatten2D = (values: number[][] | undefined = undefined): number[] => {
  if (values === undefined || values.length === 0) {
    return []
  }
  let result: number[] = []
  for (let arr of values) {
    for (let v of arr) {
      result.push(v)
    }
  }
  return result
}

// ============================================================================
// 12. 类方法默认参数
// ============================================================================

class PointClass {
  private x: number = 0
  private y: number = 0

  constructor(x: number = 0, y: number = 0) {
    this.x = x
    this.y = y
  }

  public add(dx: number = 0, dy: number = 0): PointClass {
    this.x += dx
    this.y += dy
    return this
  }

  public scale(factor: number = 1): PointClass {
    this.x *= factor
    this.y *= factor
    return this
  }

  public toString(prefix: string = "Point(", suffix: string = ")"): string {
    return `${prefix}${this.x}, ${this.y}${suffix}`
  }
}

class Calculator {
  public add(a: number, b: number = 0): number {
    return a + b
  }

  public subtract(a: number, b: number = 0): number {
    return a - b
  }

  public multiply(a: number, b: number = 1): number {
    return a * b
  }

  public divide(a: number, b: number = 1): number {
    return a / b
  }

  public power(base: number, exponent: number = 2): number {
    return Math.pow(base, exponent)
  }
}

// ============================================================================
// 13. 静态方法默认参数
// ============================================================================

class MathUtils {
  public static clamp(value: number, min: number = 0, max: number = 100): number {
    if (value < min) {
      return min
    }
    if (value > max) {
      return max
    }
    return value
  }

  public static lerp(start: number, end: number, t: number = 0.5): number {
    return start + (end - start) * t
  }

  public static roundTo(value: number, decimals: int = 0): number {
    let multiplier = Math.pow(10, decimals)
    return Math.round(value * multiplier) / multiplier
  }

  public static formatNumber(value: number, decimals: int = 2, separator: string = ", "): string {
    return value.toFixed(decimals)
  }
}

// ============================================================================
// 14. 抽象类方法默认参数
// ============================================================================

abstract class Shape {
  abstract getArea(scale: number = 1): number

  public describe(unit: string = "units"): string {
    return `Area: ${this.getArea()} ${unit}`
  }
}

class Circle extends Shape {
  private radius: number = 0

  constructor(radius: number) {
    super()
    this.radius = radius
  }

  public getArea(scale: number = 1): number {
    return Math.PI * this.radius * this.radius * scale * scale
  }
}

// ============================================================================
// 15. 构造函数重载与默认参数
// ============================================================================

class Config {
  private host: string
  private port: number
  private timeout: number

  constructor defaultConfig(host: string = "localhost", port: number = 8080) {
    this.host = host
    this.port = port
    this.timeout = 30000
  }

  constructor fromFullConfig(host: string, port: number, timeout: number) {
    this.host = host
    this.port = port
    this.timeout = timeout
  }

  overload constructor { defaultConfig, fromFullConfig }

  public toString(separator: string = ": "): string {
    return `${this.host}${separator}${this.port}${separator}${this.timeout}`
  }
}

// ============================================================================
// 16. 函数重载与默认参数
// ============================================================================

// 基础重载函数
function formatValueInt(value: int, base: int = 10): string {
  return value.toString(base)
}

function formatValueStr(value: string, encoding: string = "utf-8"): string {
  return `Encoded ${value} with ${encoding}`
}

overload formatValue { formatValueInt, formatValueStr }

// ============================================================================
// 17. 复杂类型默认参数 - ArkTS 不支持索引签名，使用 Map 替代
// ============================================================================

// Map 类型 - ArkTS 不支持索引签名 [key: string]: T，使用 Map<string, Object> 替代
function getConfigValue(
  key: string,
  config: Map<string, Object> | undefined = undefined,
  defaultValue: string = "default"
): string {
  if (config === undefined) {
    return defaultValue
  }
  let value = config.get(key)
  if (value === undefined) {
    return defaultValue
  }
  if (typeof value === "string") {
    return value as string
  }
  return defaultValue
}

// ============================================================================
// 18. Promise 返回类型默认参数
// ============================================================================

async function fetchUrl(
  url: string,
  method: string = "GET",
  timeout: number = 5000
): Promise<string> {
  // 模拟异步操作
  return `Response from ${url} via ${method}`
}

async function fetchDataWithTimeout(
  url: string,
  timeout: number = 30000,
  retries: int = 3
): Promise<string | null> {
  // 模拟异步操作
  return url
}

// ============================================================================
// 19. 元组类型与默认参数
// ============================================================================

function processTuple(pair: [number, string] | undefined = undefined): string {
  if (pair === undefined) {
    return "No pair"
  }
  return `${pair[0]}: ${pair[1]}`
}

function getCoordinates(
  center: [number, number] | undefined = undefined,
  offset: number = 0
): [number, number] {
  if (center === undefined) {
    return [offset, offset]
  }
  return [center[0] + offset, center[1] + offset]
}

// ============================================================================
// 20. 枚举类型默认参数
// ============================================================================

enum Color {
  Red,
  Green,
  Blue
}

function setColor(
  name: string,
  color: Color = Color.Red
): string {
  return `${name} has color ${color}`
}

enum Status {
  Active = 1,
  Inactive = 2,
  Pending = 3
}

function updateStatus(
  item: string,
  status: Status = Status.Pending
): string {
  return `${item} status: ${status}`
}

// ============================================================================
// 21. 只读参数与默认参数
// ============================================================================

function processReadonly(
  data: readonly number[],
  defaultValue: number = 0,
  startIndex: int = 0
): number {
  if (startIndex >= data.length) {
    return defaultValue
  }
  return data[startIndex]
}

// ============================================================================
// 22. 固定数组（FixedArray）默认参数
// ============================================================================

function processFixedArray(
  arr: FixedArray<number> | undefined = undefined,
  defaultReturn: number = 0
): number {
  if (arr === undefined || arr.length === 0) {
    return defaultReturn
  }
  return arr[0]
}

// ============================================================================
// 23. this 返回类型与默认参数
// ============================================================================

class MyStringBuilder {
  private value: string = ""

  public append(text: string, separator: string = ""): MyStringBuilder {
    if (this.value.length > 0 && separator.length > 0) {
      this.value += separator
    }
    this.value += text
    return this
  }

  public prepend(text: string, separator: string = ""): MyStringBuilder {
    if (this.value.length > 0 && separator.length > 0) {
      this.value = text + separator + this.value
    } else {
      this.value = text + this.value
    }
    return this
  }

  public build(suffix: string = ""): string {
    return this.value + suffix
  }
}

// ============================================================================
// 24. Getter/Setter 方法不使用默认参数（通过构造函数初始化）
// ============================================================================

class Temperature {
  private _celsius: number

  constructor(initialCelsius: number = 0) {
    this._celsius = initialCelsius
  }

  get celsius(): number {
    return this._celsius
  }

  set celsius(value: number) {
    this._celsius = value
  }

  public toFahrenheit(precision: int = 1): number {
    return (this._celsius * 9 / 5) + 32
  }
}

// ============================================================================
// 25. 错误处理与默认参数
// ============================================================================

function safeDivide(
  numerator: number,
  denominator: number,
  defaultValue: number = 0
): number {
  if (denominator === 0) {
    return defaultValue
  }
  return numerator / denominator
}

function parseNumber(
  text: string,
  defaultValue: number = 0
): number {
  let result = parseFloat(text)
  return isNaN(result) ? defaultValue : result
}

// ============================================================================
// 测试主函数
// ============================================================================

export function runDefaultParametersTests(): void {
  console.log("=== 基本默认参数测试 ===")
  console.log(greetWithDefault("Alice"))
  console.log(greetWithDefault("Bob", 3))
  console.log(processByteValue(42))
  console.log(processShortValue(1000))
  console.log(processIntValue(42))
  console.log(processLongValue(10000000000))
  console.log(processFloatValue(3.14f))
  console.log(processDoubleValue(2.718))
  console.log(processNumberValue(42))
  console.log(processBigintValue(12345678901234567890n))

  console.log("\n=== 布尔和字符默认参数 ===")
  console.log(processBoolean(42))
  console.log(processBoolean(42, false))
  console.log(processCharValue(c'A'))
  console.log(processCharValue(c'B', c'X'))

  console.log("\n=== 字符串默认参数 ===")
  console.log(sayHello("Alice"))
  console.log(sayHello("Bob", "Hi"))
  console.log(formatMessage("Hello World"))

  console.log("\n=== 数组默认参数 ===")
  // 5.1 基本数值类型数组
  console.log(sumBytes())
  console.log(sumBytes([1, 2, 3]))
  console.log(findFirstByte([42, 100]))
  console.log(sumShorts([100, 200, 300]))
  console.log(averageShorts([10, 20, 30, 40]))
  console.log(sumInts())
  console.log(sumInts([1, 2, 3, 4, 5]))
  console.log(findMaxInt([3, 7, 2, 9, 1]))
  console.log(findMinInt([3, 7, 2, 9, 1]))
  console.log(sumLongs([1000000, 2000000, 3000000]))
  console.log(findFirstLong([1234567890123456789]))

  // 5.2 浮点数类型数组
  console.log(sumFloats([1.0f, 2.0f, 3.0f]))
  console.log(averageFloats([1.0f, 2.0f, 3.0f, 4.0f]))
  console.log(sumDoubles([1.1, 2.2, 3.3]))
  console.log(averageNumbers([1, 2, 3, 4, 5]))

  // 5.3 bigint 数组
  console.log(sumBigints())
  console.log(sumBigints([1n, 2n, 3n, 4n, 5n]))
  console.log(maxBigint([100n, 500n, 300n, 200n]))

  // 5.4 字符串数组
  console.log(joinStrings())
  console.log(joinStrings(["a", "b", "c"]))
  console.log(joinStrings(["a", "b", "c"], "-"))
  console.log(findFirst())
  console.log(findFirst(["first", "second"]))
  console.log(findLast(["a", "b", "c"]))
  console.log(concatStrings(["Hello", " ", "World"]))

  // 5.5 布尔数组
  console.log(allTrue())
  console.log(allTrue([true, true, true]))
  console.log(allTrue([true, false, true]))
  console.log(anyTrue([false, false, false]))
  console.log(anyTrue([false, true, false]))
  console.log(countTrue([true, false, true, true, false]))

  // 5.6 字符数组
  console.log(joinChars([c'H', c'e', c'l', c'l', c'o']))
  console.log(findFirstChar([c'A', c'B', c'C']))
  let reversed = reverseChars([c'A', c'B', c'C'])
  console.log(reversed.length)
  console.log(findFirstChar())

  // 5.7 联合类型数组
  console.log(joinUnion())
  console.log(joinUnion([1, "two", 3, "four"]))
  console.log(countStringsInUnion(["a", 1, "b", 2, "c"]))
  console.log(countNumbersInUnion(["a", 1, "b", 2, "c"]))

  // 5.8 可空类型数组
  console.log(sumNullable([1, null, 3, null, 5]))
  console.log(filterNulls(["a", null, "b", null, "c"]))
  console.log(sumNullable())

  // 5.9 嵌套数组（二维数组）
  console.log(flatten2D([[1, 2], [3, 4], [5, 6]]))
  console.log(sum2D([[1, 2], [3, 4]]))
  console.log(flatten2DString([["a", "b"], ["c", "d"]]))

  // 5.10 只读数组
  console.log(sumReadonly([1, 2, 3, 4, 5]))
  console.log(findFirstReadonly(["first", "second"]))
  console.log(getLastReadonly([10, 20, 30, 40]))

  // 5.11 FixedArray
  let fixedArr: FixedArray<number> = [1.0, 2.0, 3.0]
  console.log(sumFixedArray(fixedArr))
  let fixedStrArr: FixedArray<string> = ["a", "b", "c"]
  console.log(getFirstFixed(fixedStrArr))
  let fixedByteArr: FixedArray<byte> = [1, 2, 3]
  console.log(sumFixedBytes(fixedByteArr))
  let fixedIntArr: FixedArray<int> = [10, 20, 30]
  console.log(sumFixedInts(fixedIntArr))

  // 5.12 自定义类型数组
  let users: User[] = [
    { id: 1, name: "Alice", active: true },
    { id: 2, name: "Bob", active: false },
    { id: 3, name: "Charlie", active: true }
  ]
  console.log(findUserById(users, 1))
  console.log(findUserById(users, 99))
  console.log(getActiveUsers(users).length)
  console.log(getUserNames(users))

  // 5.13 可变参数
  console.log(sumWithDefault(1))
  console.log(sumWithDefault(1, 2, 3, 4, 5))
  console.log(multiplyWithDefault(2, 3, 4))
  console.log(multiplyWithDefault())
  console.log(joinWithDefault())
  console.log(joinWithDefault("-", "a", "b", "c"))

  console.log("\n=== 对象类型默认参数 ===")
  console.log(JSON.stringify(createPoint(10, 20)))
  console.log(JSON.stringify(createPoint(10, 20, { x: 5, y: 5 })))

  console.log("\n=== 联合类型默认参数 ===")
  console.log(processUnion("Hello"))
  console.log(processUnion(42, 0))

  console.log("\n=== 可选参数与默认参数 ===")
  console.log(optionalParam("Hello"))
  console.log(optionalParam("Hello", " World"))
  console.log(mixedParams("Required"))
  console.log(mixedParams("Required", "Optional"))
  console.log(multipleDefaults())
  console.log(multipleDefaults("X"))
  console.log(multipleDefaults("X", "Y"))
  console.log(multipleDefaults("X", "Y", "Z"))
  // console.log(complexMix("req1", "opt1", 42, 99))

  console.log("\n=== 箭头函数默认参数 ===")
  console.log(arrowWithDefault(5))
  console.log(arrowWithDefault(5, 3))
  console.log(arrowStringDefault("Alice"))
  console.log(arrowMultipleDefaults())
  console.log(arrowComplexDefault("test"))

  console.log("\n=== 箭头函数 - 数组默认参数 ===")
  // 整数数组
  console.log(arrowSumInts())
  console.log(arrowSumInts([1, 2, 3, 4, 5]))
  // 浮点数数组
  console.log(arrowSumFloats([1.0f, 2.0f, 3.0f]))
  // 数字数组
  console.log(arrowAverageNumbers([1, 2, 3, 4, 5]))
  console.log(arrowAverageNumbers())
  // 字符串数组
  console.log(arrowJoinStrings())
  console.log(arrowJoinStrings(["a", "b", "c"]))
  console.log(arrowJoinStrings(["a", "b", "c"], "-"))
  console.log(arrowConcatStrings(["Hello", " ", "World"]))
  console.log(arrowConcatStrings())
  // 只读字符串数组
  console.log(arrowFindFirstString())
  console.log(arrowFindFirstString(["first", "second"]))
  // 布尔数组
  console.log(arrowAllTrue())
  console.log(arrowAllTrue([true, true, true]))
  console.log(arrowAllTrue([true, false, true]))
  // 字符数组
  console.log(arrowJoinChars([c'H', c'e', c'l', c'l', c'o']))
  console.log(arrowJoinChars())
  // 联合类型数组
  console.log(arrowJoinUnion())
  console.log(arrowJoinUnion([1, "two", 3, "four"]))
  console.log(arrowJoinUnion([1, "two", 3, "four"], " - "))
  // bigint 数组
  console.log(arrowSumBigints())
  console.log(arrowSumBigints([1n, 2n, 3n, 4n, 5n]))
  // 二维数组
  console.log(arrowFlatten2D())
  console.log(arrowFlatten2D([[1, 2], [3, 4], [5, 6]]))

  console.log("\n=== 类方法默认参数 ===")
  let point = new PointClass()
  point.add(10, 20).scale(2)
  console.log(point.toString())
  console.log(new PointClass(5, 10).toString())

  console.log("\n=== Calculator 类 ===")
  let calc = new Calculator()
  console.log(calc.add(5))
  console.log(calc.subtract(10, 3))
  console.log(calc.multiply(7, 3))
  console.log(calc.power(2))

  console.log("\n=== 静态方法默认参数 ===")
  console.log(MathUtils.clamp(50))
  console.log(MathUtils.clamp(150))
  console.log(MathUtils.clamp(-10, 0, 100))
  console.log(MathUtils.lerp(0, 100))
  console.log(MathUtils.lerp(0, 100, 0.75))
  console.log(MathUtils.roundTo(3.14159))
  console.log(MathUtils.roundTo(3.14159, 4))

  console.log("\n=== 抽象类默认参数 ===")
  let circle = new Circle(5)
  console.log(circle.getArea())
  console.log(circle.getArea(2))
  console.log(circle.describe())

  console.log("\n=== 构造函数默认参数 ===")
  let config1 = new Config()
  console.log(config1.toString())
  let config2 = new Config("example.com", 443)
  console.log(config2.toString())

  console.log("\n=== 函数重载默认参数 ===")
  console.log(formatValue(42))
  console.log(formatValue(42, 16))
  console.log(formatValue("hello"))
  console.log(formatValue("hello", "utf-16"))

  console.log("\n=== 元组类型默认参数 ===")
  console.log(processTuple())
  console.log(processTuple([42, "answer"]))
  console.log(getCoordinates())
  console.log(getCoordinates([10, 20]))
  console.log(getCoordinates([10, 20], 5))

  console.log("\n=== 枚举类型默认参数 ===")
  console.log(setColor("Red Box"))
  console.log(setColor("Blue Box", Color.Blue))
  console.log(updateStatus("Task 1"))
  console.log(updateStatus("Task 2", Status.Active))

  console.log("\n=== 只读参数默认参数 ===")
  console.log(processReadonly([1.0, 2.0, 3.0, 4.0, 5.0]))
  console.log(processReadonly([1.0, 2.0, 3.0], 99))
  console.log(processReadonly([1.0, 2.0, 3.0], 0.0, 10))

  console.log("\n=== MyStringBuilder 类 ===")
  let builder = new MyStringBuilder()
  builder.append("Hello").append("World", " ").append("!", " ")
  console.log(builder.build())

  console.log("\n=== Temperature 类 ===")
  let temp = new Temperature(25)
  console.log(temp.celsius)
  temp.celsius = 30
  console.log(temp.celsius)
  console.log(temp.toFahrenheit())

  console.log("\n=== 错误处理默认参数 ===")
  console.log(safeDivide(10, 2))
  console.log(safeDivide(10, 0))
  console.log(safeDivide(10, 0, -1))
  console.log(parseNumber("42"))
  console.log(parseNumber("invalid", 0))
}

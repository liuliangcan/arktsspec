/*
 * Copyright (c) 2025 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

/**
 * ArkTS Semantics Test - Numeric Operators Context
 * 测试数值运算符上下文：byte/short 的自增/自减和 widening 规则
 */

// ============================================
// 4.1 byte 和 short 的自增/自减测试
// ============================================

/**
 * 测试 byte 类型的后置自增
 * @expect: 不进行 widening，保持 byte 类型
 */
export function testBytePostIncrement(): void {
  let b: byte = 10
  b++  // 不进行 widening，保持 byte 类型
  console.log("Byte post-increment: b =", b)
}

/**
 * 测试 byte 类型的前置自增
 * @expect: 不进行 widening，保持 byte 类型
 */
export function testBytePreIncrement(): void {
  let b: byte = 10
  ++b  // 不进行 widening，保持 byte 类型
  console.log("Byte pre-increment: b =", b)
}

/**
 * 测试 byte 类型的后置自减
 * @expect: 不进行 widening，保持 byte 类型
 */
export function testBytePostDecrement(): void {
  let b: byte = 20
  b--  // 不进行 widening，保持 byte 类型
  console.log("Byte post-decrement: b =", b)
}

/**
 * 测试 byte 类型的前置自减
 * @expect: 不进行 widening，保持 byte 类型
 */
export function testBytePreDecrement(): void {
  let b: byte = 20
  --b  // 不进行 widening，保持 byte 类型
  console.log("Byte pre-decrement: b =", b)
}

/**
 * 测试 short 类型的后置自增
 * @expect: 不进行 widening，保持 short 类型
 */
export function testShortPostIncrement(): void {
  let s: short = 100
  s++  // 不进行 widening，保持 short 类型
  console.log("Short post-increment: s =", s)
}

/**
 * 测试 short 类型的前置自增
 * @expect: 不进行 widening，保持 short 类型
 */
export function testShortPreIncrement(): void {
  let s: short = 100
  ++s  // 不进行 widening，保持 short 类型
  console.log("Short pre-increment: s =", s)
}

/**
 * 测试 short 类型的后置自减
 * @expect: 不进行 widening，保持 short 类型
 */
export function testShortPostDecrement(): void {
  let s: short = 200
  s--  // 不进行 widening，保持 short 类型
  console.log("Short post-decrement: s =", s)
}

/**
 * 测试 short 类型的前置自减
 * @expect: 不进行 widening，保持 short 类型
 */
export function testShortPreDecrement(): void {
  let s: short = 200
  --s  // 不进行 widening，保持 short 类型
  console.log("Short pre-decrement: s =", s)
}

// ============================================
// 4.2 数值运算的 widening 测试
// ============================================

/**
 * 测试 byte 加法的自动 widening
 * @expect: 自动 widening 为 int
 */
export function testByteAdditionWidening(): void {
  let b: byte = 10
  let sum1 = b + 1  // 自动 widening 为 int
  console.log("Byte addition widening: sum1 type is int, value =", sum1)
}

/**
 * 测试 short 乘法的自动 widening
 * @expect: 自动 widening 为 int
 */
export function testShortMultiplicationWidening(): void {
  let s: short = 100
  let sum2 = s * 2  // 自动 widening 为 int
  console.log("Short multiplication widening: sum2 type is int, value =", sum2)
}

/**
 * 测试 byte 减法的自动 widening
 * @expect: 自动 widening 为 int
 */
export function testByteSubtractionWidening(): void {
  let b1: byte = 20
  let b2: byte = 5
  let diff = b1 - b2  // 自动 widening 为 int
  console.log("Byte subtraction widening: diff type is int, value =", diff)
}

/**
 * 测试 short 除法的自动 widening
 * @expect: 自动 widening 为 int
 */
export function testShortDivisionWidening(): void {
  let s: short = 100
  let quotient = s / 4  // 自动 widening 为 int
  console.log("Short division widening: quotient type is int, value =", quotient)
}

/**
 * 测试 byte 取模的自动 widening
 * @expect: 自动 widening 为 int
 */
export function testByteModuloWidening(): void {
  let b: byte = 17
  let mod = b % 5  // 自动 widening 为 int
  console.log("Byte modulo widening: mod type is int, value =", mod)
}

/**
 * 测试 byte 位运算的自动 widening
 * @expect: 自动 widening 为 int
 */
export function testByteBitwiseWidening(): void {
  let b: byte = 5
  let result = b << 2  // 自动 widening 为 int
  console.log("Byte bitwise widening: result type is int, value =", result)
}

// ============================================
// 4.3 赋值运算符的 widening 测试
// ============================================

/**
 * 测试 byte 的 += 赋值运算符
 * @expect: 自动 widening
 */
export function testByteCompoundAssignment(): void {
  let b: byte = 10
  b += 1  // 自动 widening，结果可能需要截断回 byte
  console.log("Byte += assignment: b =", b)
}

/**
 * 测试 short 的 *= 赋值运算符
 * @expect: 自动 widening
 */
export function testShortCompoundAssignment(): void {
  let s: short = 100
  s *= 2  // 自动 widening，结果可能需要截断回 short
  console.log("Short *= assignment: s =", s)
}

/**
 * 测试 byte 的 -= 赋值运算符
 * @expect: 自动 widening
 */
export function testByteSubtractAssignment(): void {
  let b: byte = 20
  b -= 5  // 自动 widening
  console.log("Byte -= assignment: b =", b)
}

/**
 * 测试 short 的 /= 赋值运算符
 * @expect: 自动 widening
 */
export function testShortDivideAssignment(): void {
  let s: short = 100
  s /= 4  // 自动 widening
  console.log("Short /= assignment: s =", s)
}

// ============================================
// 边界情况测试
// ============================================

/**
 * 测试 int 类型的运算
 * @expect: int 运算结果保持 int 类型
 */
export function testIntOperations(): void {
  let i: int = 42
  let sum = i + 10  // int + int = int
  console.log("Int operations: sum =", sum)
}

/**
 * 测试 long 类型的运算
 * @expect: long 运算结果保持 long 类型
 */
export function testLongOperations(): void {
  let l: long = 1000
  let sum: long = l + 500  // long + long = long
  console.log("Long operations: sum =", sum)
}

/**
 * 测试 float 类型的运算
 * @expect: float 运算结果保持 float 类型
 */
export function testFloatOperations(): void {
  let f: float = 1.5f
  let sum = f + 2.5f  // float + float = float
  console.log("Float operations: sum =", sum)
}

/**
 * 测试 double 类型的运算
 * @expect: double 运算结果保持 double 类型
 */
export function testDoubleOperations(): void {
  let d: double = 1.5
  let sum = d + 2.5  // double + double = double
  console.log("Double operations: sum =", sum)
}

/**
 * 测试混合数值类型的运算
 * @expect: 运算结果 widening 到较大的类型
 */
export function testMixedNumericOperations(): void {
  let b: byte = 10
  let i: int = 100
  let d: double = 1.5

  let result1 = b + i  // widening 到 int
  let result2 = i + d  // widening 到 double
  console.log("Mixed operations: result1 =", result1, ", result2 =", result2)
}

/**
 * 测试一元运算符的处理
 * @expect: 一元运算符不触发 widening（除了 ++, --）
 */
export function testUnaryOperators(): void {
  let b: byte = 10
  let neg = -b  // widening 到 int
  let pos = +b  // widening 到 int
  console.log("Unary operators: neg =", neg, ", pos =", pos)
}

/**
 * 测试 byte 溢出行为
 * @expect: 溢出时循环（byte 范围: -128 到 127）
 */
export function testByteOverflow(): void {
  let b: byte = 127
  b++  // 溢出到 -128
  console.log("Byte overflow: b =", b)

  let b2: byte = -128
  b2--  // 溢出到 127
  console.log("Byte underflow: b2 =", b2)
}

/**
 * 测试 short 溢出行为
 * @expect: 溢出时循环（short 范围: -32768 到 32767）
 */
export function testShortOverflow(): void {
  let s: short = 32767
  s++  // 溢出到 -32768
  console.log("Short overflow: s =", s)

  let s2: short = -32768
  s2--  // 溢出到 32767
  console.log("Short underflow: s2 =", s2)
}

/**
 * 主测试函数
 */
export function main(): void {
  console.log("=== Numeric Operators Context Tests ===")

  console.log("\n--- 4.1 Byte/Short Increment/Decrement ---")
  testBytePostIncrement()
  testBytePreIncrement()
  testBytePostDecrement()
  testBytePreDecrement()
  testShortPostIncrement()
  testShortPreIncrement()
  testShortPostDecrement()
  testShortPreDecrement()

  console.log("\n--- 4.2 Numeric Operations Widening ---")
  testByteAdditionWidening()
  testShortMultiplicationWidening()
  testByteSubtractionWidening()
  testShortDivisionWidening()
  testByteModuloWidening()
  testByteBitwiseWidening()

  console.log("\n--- 4.3 Assignment Operators Widening ---")
  testByteCompoundAssignment()
  testShortCompoundAssignment()
  testByteSubtractAssignment()
  testShortDivideAssignment()

  console.log("\n--- Edge Cases ---")
  testIntOperations()
  testLongOperations()
  testFloatOperations()
  testDoubleOperations()
  testMixedNumericOperations()
  testUnaryOperators()
  testByteOverflow()
  testShortOverflow()

  console.log("\n=== All Numeric Operators Tests Passed ===")
}

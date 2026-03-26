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
 * ArkTS Semantics Test Suite Main Entry Point
 *
 * 这是 ArkTS 静态语义规范测试套件的主入口文件。
 * 包含所有26个测试类别的统一测试入口。
 */

// ============================================
// 导入所有测试模块
// ============================================

// 1. 基础语义规则测试
import { testStandaloneIntegerLiteral, testStandaloneFloatLiteral, testStandaloneFloatArrayLiteral,
         testStandaloneMixedArrayLiteral, testStandaloneStringLiteral, testStandaloneBooleanLiteral,
         testObjectLiteralWithTargetType, testArrayLiteralAsStandalone, testTupleLiteralAsStandalone,
         testEmptyArrayLiteral, testNullLiteral, testUndefinedLiteral } from './01_basic_semantic_rules'
import { main as basicSemanticsMain } from './01_basic_semantic_rules'

// 2. 赋值类上下文测试
import { main as assignmentContextsMain } from './02_assignment_contexts'

// 3. 变量初始化上下文测试
import { main as variableInitMain } from './03_variable_initialization'

// 4. 数值运算符上下文测试
import { main as numericOperatorsMain } from './04_numeric_operators'

// 5. 字符串运算符上下文测试
import { main as stringOperatorsMain } from './05_string_operators'

// 6. 类型参数语义测试
import { main as typeParametersMain } from './06_type_parameters'

// 7. 子类型关系测试
import { main as subtypeRelationshipsMain } from './07_subtype_relationships'

// 8. 非泛型类和接口的子类型测试
import { main as classInterfaceSubtypeMain } from './08_class_interface_subtype'

// 9. 泛型类和接口的子类型测试
import { main as genericSubtypeMain } from './09_generic_subtype'

// 10. 字面类型的子类型测试
import { main as literalTypeSubtypeMain } from './10_literal_type_subtype'

// 11. 元组类型的子类型测试
import { main as tupleSubtypeMain } from './11_tuple_subtype'

// 12. 联合类型的子类型测试
import { main as unionTypeSubtypeMain } from './12_union_type_subtype'

// 13. 函数类型的子类型测试
import { main as functionTypeSubtypeMain } from './13_function_type_subtype'

// 14. 固定大小数组类型的子类型测试
import { main as fixedArraySubtypeMain } from './14_fixed_array_subtype'

// 15. 交集类型和差异类型的子类型测试
import { main as intersectionDifferenceSubtypeMain } from './15_intersection_difference_subtype'

// 16. 类型等同性测试（已整合到15）
import { main as typeEqualityMain } from './17_type_equality'

// 17. 可赋值性测试
import { main as assignabilityMain } from './18_assignability'

// 18. 变异性测试（协变、逆变、不变）
import { main as varianceMain } from './19_variance'

// 19. 调用参数兼容性测试
import { main as callParametersMain } from './20_call_parameters'

// 20. 类型推断、重载、覆盖等测试
import { main as typeInferenceMain } from './21-26_type_inference_overrides'

// ============================================
// 测试套件配置
// ============================================

interface TestSuite {
  name: string
  priority: 'P0' | 'P1' | 'P2'
  description: string
  run: () => void
}

const testSuites: TestSuite[] = [
  {
    name: '1. Basic Semantic Rules',
    priority: 'P0',
    description: '独立表达式类型推断和对象字面量错误',
    run: basicSemanticsMain
  },
  {
    name: '2. Assignment Contexts',
    priority: 'P0',
    description: '显式类型变量的赋值和隐式类型推断的赋值',
    run: assignmentContextsMain
  },
  {
    name: '3. Variable Initialization',
    priority: 'P0',
    description: '显式类型初始化和隐式类型初始化',
    run: variableInitMain
  },
  {
    name: '4. Numeric Operators',
    priority: 'P0',
    description: 'byte/short 的自增/自减和 widening 规则',
    run: numericOperatorsMain
  },
  {
    name: '5. String Operators',
    priority: 'P0',
    description: '字符串连接和类型转换',
    run: stringOperatorsMain
  },
  {
    name: '6. Type Parameters',
    priority: 'P0',
    description: '类型参数约束、显式类型参数、目标类型为类型参数',
    run: typeParametersMain
  },
  {
    name: '7. Subtype Relationships',
    priority: 'P0',
    description: '基本子类型关系、数组和元组的子类型关系',
    run: subtypeRelationshipsMain
  },
  {
    name: '8. Class/Interface Subtypes',
    priority: 'P0',
    description: '非泛型类和接口的子类型关系',
    run: classInterfaceSubtypeMain
  },
  {
    name: '9. Generic Subtypes',
    priority: 'P1',
    description: '泛型类和接口的子类型关系',
    run: genericSubtypeMain
  },
  {
    name: '10. Literal Type Subtypes',
    priority: 'P1',
    description: '数值、字符串、布尔字面类型的子类型关系',
    run: literalTypeSubtypeMain
  },
  {
    name: '11. Tuple Subtypes',
    priority: 'P1',
    description: '元组类型的等同性、协变性和逆变性',
    run: tupleSubtypeMain
  },
  {
    name: '12. Union Type Subtypes',
    priority: 'P0',
    description: '联合类型的子类型关系、排序和去重',
    run: unionTypeSubtypeMain
  },
  {
    name: '13. Function Type Subtypes',
    priority: 'P1',
    description: '函数类型的协变性、逆变性、参数数量',
    run: functionTypeSubtypeMain
  },
  {
    name: '14. Fixed Array Subtypes',
    priority: 'P1',
    description: '固定大小数组的协变性和运行时检查',
    run: fixedArraySubtypeMain
  },
  {
    name: '15. Intersection/Difference Subtypes',
    priority: 'P2',
    description: '交集类型和差异类型的子类型关系',
    run: intersectionDifferenceSubtypeMain
  },
  {
    name: '16. Type Equality',
    priority: 'P1',
    description: '数组、元组、联合类型、类型别名的等同性',
    run: typeEqualityMain
  },
  {
    name: '17. Assignability',
    priority: 'P0',
    description: '子类型的可赋值性、隐式转换、不对称性',
    run: assignabilityMain
  },
  {
    name: '18. Variance',
    priority: 'P1',
    description: '不变性、协变性和逆变性',
    run: varianceMain
  },
  {
    name: '19. Call Parameters',
    priority: 'P1',
    description: '展开表达式、常规参数、Rest 参数、可选参数',
    run: callParametersMain
  },
  {
    name: '20. Type Inference & More',
    priority: 'P0',
    description: '类型推断、函数重载、覆盖、类型擦除、智能转换、静态初始化',
    run: typeInferenceMain
  }
]

// ============================================
// 测试执行器
// ============================================

// 测试结果接口（ArkTS 不支持对象字面量类型）
interface TestResult {
  passed: number
  failed: number
  errors: string[]
}

// 测试结果实现类
class TestResultImpl implements TestResult {
  public passed: number
  public failed: number
  public errors: string[]

  constructor(passed: number, failed: number, errors: string[]) {
    this.passed = passed
    this.failed = failed
    this.errors = errors
  }
}

class TestRunner {
  private results: Map<string, TestResult> = new Map<string, TestResult>()

  /**
   * 运行所有测试套件
   */
  runAll(): void {
    console.log('╔════════════════════════════════════════════════════════════════╗')
    console.log('║   ArkTS Semantics Test Suite - Full Test Run                 ║')
    console.log('╚════════════════════════════════════════════════════════════════╝')
    console.log('')

    for (const suite of testSuites) {
      this.runSuite(suite)
    }

    this.printSummary()
  }

  /**
   * 运行指定优先级的测试套件
   */
  runByPriority(priority: 'P0' | 'P1' | 'P2'): void {
    console.log(`╔════════════════════════════════════════════════════════════════╗`)
    console.log(`║   ArkTS Semantics Test Suite - ${priority} Tests              ║`)
    console.log(`╚════════════════════════════════════════════════════════════════╝`)
    console.log('')

    for (const suite of testSuites) {
      if (suite.priority === priority) {
        this.runSuite(suite)
      }
    }

    this.printSummary()
  }

  /**
   * 运行单个测试套件
   */
  runSuite(suite: TestSuite): void {
    console.log(`▶ Running: ${suite.name}`)
    console.log(`  Priority: ${suite.priority}`)
    console.log(`  Description: ${suite.description}`)

    try {
      suite.run()
      this.results.set(suite.name, new TestResultImpl(1, 0, []))
      console.log(`  ✓ Status: PASSED`)
    } catch (error) {
      this.results.set(suite.name, new TestResultImpl(0, 1, [String(error)]))
      console.log(`  ✗ Status: FAILED`)
      console.log(`  Error: ${error}`)
    }

    console.log('')
  }

  /**
   * 打印测试摘要
   */
  private printSummary(): void {
    console.log('╔════════════════════════════════════════════════════════════════╗')
    console.log('║   Test Summary                                                ║')
    console.log('╚════════════════════════════════════════════════════════════════╝')
    console.log('')

    let totalPassed = 0
    let totalFailed = 0

    // ArkTS 不支持 for-of 解构，使用 forEach
    this.results.forEach((result: TestResult, name: string): void => {
      const status = result.failed === 0 ? '✓ PASSED' : '✗ FAILED'
      console.log(`${status}: ${name}`)
      totalPassed += result.passed
      totalFailed += result.failed
    })

    console.log('')
    console.log('────────────────────────────────────────────────────────────────')
    console.log(`Total: ${testSuites.length} test suites`)
    console.log(`Passed: ${totalPassed}`)
    console.log(`Failed: ${totalFailed}`)

    // 修复 toFixed 问题：转换为 double 类型
    const total: double = totalPassed + totalFailed
    const successRate: double = total > 0 ? (totalPassed / total) * 100 : 0
    console.log(`Success Rate: ${successRate.toFixed(1)}%`)
    console.log('────────────────────────────────────────────────────────────────')
  }
}

// ============================================
// 导出测试运行器
// ============================================

 const testRunner = new TestRunner()

/**
 * 运行所有测试的主函数
 */
 function runAllTests(): void {
  testRunner.runAll()
}

/**
 * 只运行 P0 测试（核心功能）
 */
 function runP0Tests(): void {
  testRunner.runByPriority('P0')
}

/**
 * 只运行 P1 测试（重要功能）
 */
 function runP1Tests(): void {
  testRunner.runByPriority('P1')
}

/**
 * 只运行 P2 测试（边界情况）
 */
 function runP2Tests(): void {
  testRunner.runByPriority('P2')
}

// ============================================
// 主程序入口
// ============================================

 function main(): void {
  // 默认运行所有测试
  runAllTests()
}

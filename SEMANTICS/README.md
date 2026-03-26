# ArkTS 静态语义规范测试套件

本目录包含完整的 ArkTS 静态语义规范测试代码，涵盖26个主要测试类别。

## 测试文件列表

### P0 核心功能测试（必须测试）

| 文件 | 描述 |
|------|------|
| `01_basic_semantic_rules.ets` | 基础语义规则：独立表达式类型推断和对象字面量错误 |
| `02_assignment_contexts.ets` | 赋值类上下文：显式类型变量的赋值和隐式类型推断的赋值 |
| `03_variable_initialization.ets` | 变量初始化上下文：显式类型初始化和隐式类型初始化 |
| `04_numeric_operators.ets` | 数值运算符上下文：byte/short 的自增/自减和 widening 规则 |
| `05_string_operators.ets` | 字符串运算符上下文：字符串连接和类型转换 |
| `06_type_parameters.ets` | 类型参数语义：类型参数约束、显式类型参数、目标类型为类型参数 |
| `07_subtype_relationships.ets` | 子类型关系：基本子类型关系、数组和元组的子类型关系 |
| `08_class_interface_subtype.ets` | 非泛型类和接口的子类型关系 |
| `12_union_type_subtype.ets` | 联合类型的子类型关系：排序和去重 |
| `17_type_equality.ets` | 类型等同性：数组、元组、联合类型、类型别名的等同性 |
| `18_assignability.ets` | 可赋值性：子类型的可赋值性、隐式转换、不对称性 |
| `21-26_type_inference_overrides.ets` | 类型推断、函数重载、覆盖、类型擦除、智能转换、静态初始化 |

### P1 重要功能测试（应该测试）

| 文件 | 描述 |
|------|------|
| `09_generic_subtype.ets` | 泛型类和接口的子类型关系 |
| `10_literal_type_subtype.ets` | 字面类型的子类型关系：数值、字符串、布尔字面类型 |
| `11_tuple_subtype.ets` | 元组类型的子类型关系：等同性、协变性和逆变性 |
| `13_function_type_subtype.ets` | 函数类型的子类型关系：协变性、逆变性、参数数量 |
| `14_fixed_array_subtype.ets` | 固定大小数组类型的子类型关系：协变性和运行时检查 |
| `19_variance.ets` | 变异性：不变性、协变性和逆变性 |
| `20_call_parameters.ets` | 调用参数兼容性：展开表达式、常规参数、Rest 参数、可选参数 |

### P2 边界情况测试（可以测试）

| 文件 | 描述 |
|------|------|
| `15_intersection_difference_subtype.ets` | 交集类型和差异类型的子类型关系 |

### 主入口文件

| 文件 | 描述 |
|------|------|
| `main.ets` | 测试套件主入口，包含测试运行器和测试配置 |

## 测试覆盖率目标

| 功能模块 | 覆盖率目标 |
|---------|-----------|
| 基础语义规则 | 100% |
| 类型推断规则 | 100% |
| 子类型关系 | 100% |
| 可赋值性 | 100% |
| 变异性规则 | 100% |
| 函数重载 | 100% |
| 方法覆盖 | 100% |
| 类型擦除 | 100% |
| 智能转换 | 100% |
| 静态初始化 | 100% |

## 使用方法

### 运行所有测试

```typescript
import { runAllTests } from './main'

runAllTests()
```

### 按优先级运行测试

```typescript
import { runP0Tests, runP1Tests, runP2Tests } from './main'

// 只运行 P0 核心功能测试
runP0Tests()

// 只运行 P1 重要功能测试
runP1Tests()

// 只运行 P2 边界情况测试
runP2Tests()
```

### 运行单个测试文件

```typescript
import { main as basicSemanticsMain } from './01_basic_semantic_rules'

basicSemanticsMain()
```

## 关键规则验证

### 规则 1: 独立表达式类型推断
- **规则**: 无目标类型时按独立表达式规则推断
- **测试文件**: `01_basic_semantic_rules.ets`

### 规则 2: 赋值类上下文的类型推断
- **规则**: 右侧表达式类型从左侧推断或按独立表达式规则
- **测试文件**: `02_assignment_contexts.ets`

### 规则 3: 数值运算的 widening
- **规则**: byte 和 short 在大多数运算中自动 widening 到 int
- **测试文件**: `04_numeric_operators.ets`

### 规则 4: 子类型关系的传递性
- **规则**: 子类型关系是传递的（A<:B 且 B<:C ⇒ A<:C）
- **测试文件**: `07_subtype_relationships.ets`

### 规则 5: 函数类型的变异性
- **规则**: 返回类型协变，参数类型逆变
- **测试文件**: `13_function_type_subtype.ets`

### 规则 6: 类型推断的保守性
- **规则**: 类型推断采用保守策略，避免过度推断
- **测试文件**: `21-26_type_inference_overrides.ets`

### 规则 7: 智能转换的控制流分析
- **规则**: 基于控制流分析进行智能类型转换
- **测试文件**: `21-26_type_inference_overrides.ets`

## 注意事项

1. **类型系统的复杂性**:
   - 子类型关系涉及多种类型（类、接口、泛型、联合等）
   - 需要区分类型等同性和子类型关系
   - 数组和元组的子类型规则不同

2. **类型推断的局限性**:
   - 类型推断不是万能的，有时需要显式类型注解
   - 复杂的表达式可能需要分步推断
   - 条件表达式的类型推断有其特殊规则

3. **变异性的正确使用**:
   - 协变性适用于返回类型
   - 逆变性适用于参数类型
   - 不变性适用于可变数据结构

4. **运行时与编译时的差异**:
   - 泛型类型在运行时被擦除
   - 固定大小数组有运行时类型检查
   - 智能转换仅存在于编译时

5. **性能考虑**:
   - 复杂的类型推断可能影响编译性能
   - 深层的控制流分析可能增加编译时间
   - 需要在类型安全性和性能之间平衡

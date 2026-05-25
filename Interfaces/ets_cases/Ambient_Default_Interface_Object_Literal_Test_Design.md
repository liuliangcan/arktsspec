# Ambient Interface Default Method 与对象字面量测试设计

## 1. 需求背景

当前关注 ArkTS 静态语言规范中，导入声明文件 `.d.ets` 后，`declare interface` 中带 `default` 标记的方法是否能正确参与对象字面量的接口类型推断与默认方法调用。

开发补充的场景如下：

```ets
import { I1, I2 } from './declare.d.ets'

let i11: I1 = {
  foo1(s: string) {
    return s
  }
}

let i12: I1 = {
  foo1: (s: string) => {
    return s
  }
}

let i21: I2 = {
  foo2(s: int) {
    return s
  }
}

let i22: I2 = {
  foo2: (s: int) => {
    return s
  }
}
```

该场景本质上验证：对象字面量只提供无默认实现的接口方法时，是否仍能通过 `default` 方法调用到接口默认实现。

## 2. 规范依据

依据 `spec/ambients.md`：

- `declare interface` 中方法如果标记 `default`，表示对应非 ambient interface 必须存在默认实现。
- 带 `default` 的 ambient interface 方法可以使实现类不显式实现该方法。
- 未标记 `default` 的 ambient interface 方法没有默认实现，实现类必须自己实现。

依据 `spec/expressions.md` 的 `Object Literal of Interface Type`：

- 对象字面量的目标类型为接口时，会为该接口隐式创建匿名类。
- 对象字面量必须为所有“没有默认实现”的接口方法提供实现。
- 如果接口方法有默认实现，对象字面量可以省略该方法，也可以选择提供新的实现。

## 3. 逆向分析

开发补充用例暴露的关键风险点：

1. `declare interface` 的 `default` 标记可能没有传递到对象字面量的匿名类生成逻辑，导致对象字面量被错误要求必须实现 `foo`。
2. `foo1(s: string) {}` 方法简写和 `foo1: (s: string) => {}` 函数属性写法可能在接口方法实现判定上存在差异。
3. `default foo` 位于接口成员前后不同顺序时，可能影响接口成员收集。
4. 只导入 `.d.ets` 后，运行时调用默认方法可能无法找到非 ambient 接口中的默认实现。
5. `.d.ets` 中 `default` 方法签名与源接口默认实现签名不一致时，可能未正确诊断。

## 4. 测试范围

### 4.1 正向用例

- `I1` 中普通方法在前，`default foo` 在后。
- `I2` 中 `default foo` 在前，普通方法在后。
- 对象字面量使用方法简写实现必需方法。
- 对象字面量使用箭头函数属性实现必需方法。
- 对象字面量省略 default 方法后，调用 default 方法应返回接口默认实现结果。
- 对象字面量显式覆写 default 方法后，应调用对象字面量自身实现。

### 4.2 负向用例

- `.d.ets` 中 ambient interface 方法带方法体，应编译失败。
- `.d.ets` 中方法未标记 `default`，对象字面量省略该方法，应编译失败。
- 对象字面量新增接口不存在的方法，应编译失败。
- `.d.ets` 中 `default` 方法签名与非 ambient interface 默认实现不一致，应编译失败或至少作为待确认风险反馈。

## 5. 预期结论

开发补充的正向用例应编译运行成功，断言全部通过：

```text
i11.foo('Ifoo')   -> 'Ifoo'
i11.foo1('Ifoo11') -> 'Ifoo11'
i12.foo('Ifoo')   -> 'Ifoo'
i12.foo1('Ifoo12') -> 'Ifoo12'
i21.foo('Ifoo21') -> 'Ifoo21'
i21.foo2(21)      -> 21
i22.foo('Ifoo22') -> 'Ifoo22'
i22.foo2(22)      -> 22
```

如果当前编译器要求对象字面量必须实现 `default foo`，或者运行时无法调用 `foo`，则说明 ambient default interface method 与 object literal 匿名类生成/链接逻辑存在缺陷。

# ArkTS 重载解析问题：父类泛型方法与子类 Object 方法错误分派

## 问题摘要

当父类定义一个泛型方法，子类定义一个同名但非泛型、参数类型为 `Object` 的方法时，通过父类静态类型引用调用该方法，在部分上下文中会错误分派到子类 `Object` 方法。

该问题由以下模式暴露：

```ts
class Parent {
  res: int = 0

  testedMethod<A>(p: A): Parent {
    this.res = 1
    return new Parent()
  }
}

class Child extends Parent {
  testedMethod(p: Object): Child {
    this.res = 2
    return new Child()
  }
}

function main(): void {
  let c: Child = new Child()
  let p: Parent = c

  p.testedMethod(new Object())
  arktest.assertTrue(c.res == 1)
}
```

这里 `p` 和 `c` 指向同一个运行时对象，只是静态类型不同：

- `c` 的静态类型是 `Child`
- `p` 的静态类型是 `Parent`
- 两者运行时指向同一个 `Child` 实例

因此通过检查 `c.res` 的值，可以判断实际执行的是父类方法还是子类方法。

## 预期行为

`p.testedMethod(new Object())` 应选择并执行父类方法：

```ts
Parent.testedMethod<A>(p: A)
```

预期结果：

```ts
c.res == 1
```

原因：

1. `Child.testedMethod(p: Object)` 与 `Parent.testedMethod<A>(p: A)` 不满足 override-compatible。
2. 两个方法的类型参数个数不同：父类方法有 1 个类型参数，子类方法没有类型参数。
3. 子类 `Object` 方法不应被登记为父类泛型方法的 override 实现。
4. 通过静态类型 `Parent` 解析出的父类泛型方法，运行期不应跳转到子类 `Object` 方法。

## 实际行为

以下 compile-pass 用例编译成功，但运行失败：

```text
/home/xhl/arkcompiler/test/semantics_nullish_overload_cases/compile-pass/SEM_PASS_005_parent_static_type_keeps_parent_generic.ets
```

运行日志：

```text
expected true but was false
Unhandled exception: std.core.AssertionError
AssertionError: expected true but was false
    at std.testing.arktest.assertTrue
    at SEM_PASS_005_parent_static_type_keeps_parent_generic.ETSGLOBAL.main
```

这说明 `c.res` 实际变成了 `2`，即实际执行了：

```ts
Child.testedMethod(p: Object)
```

## 上下文不一致现象

等价的 runtime 顶层用例当前输出符合预期：

```text
/home/xhl/arkcompiler/test/semantics_nullish_overload_cases/runtime/SEM_RT_005_parent_static_type_keeps_parent_generic.ets
```

实际输出：

```text
1
```

也就是说，当前实现存在上下文差异：

- 在 `function main()` 内调用时，错误分派到子类 `Object` 方法。
- 在顶层代码中调用时，输出符合预期，执行父类泛型方法。

这说明问题可能与方法调用 lowering、运行期分派表或函数体内调用解析有关。

## 相关 nullish 覆盖结果

本次同时补充了 `null` / `undefined` 场景，验证它们不应错误选择子类 `Object` 方法。

以下 compile-pass 用例验证通过：

```text
SEM_PASS_001_null_selects_inherited_generic_method.ets
SEM_PASS_002_undefined_selects_inherited_generic_method.ets
SEM_PASS_003_explicit_null_generic_selects_parent.ets
SEM_PASS_006_parent_static_type_null_keeps_parent_generic.ets
```

这些用例说明：

- `null` 不能匹配 `Object` 参数。
- `undefined` 不能匹配 `Object` 参数。
- 当子类 `Object` overload 不可用时，应继续选择父类泛型方法。
- 显式泛型实参 `<null>` 时，也应绑定父类泛型方法。

负向编译用例也符合预期：

```text
SEM_FAIL_001_object_method_reject_null.ets
SEM_FAIL_002_object_method_reject_undefined.ets
```

编译器诊断：

```text
Semantic error ESE0127: No matching call signature for testedMethod(null)
Semantic error ESE0046: Type 'null' is not compatible with type 'Object'

Semantic error ESE0127: No matching call signature for testedMethod(undefined)
Semantic error ESE0046: Type 'undefined' is not compatible with type 'Object'
```

这说明 `null` / `undefined` 与 `Object` 不兼容这一点在独立负向用例中是正确的。

## 验证环境与结果

用例已拷贝到 WSL 环境：

```text
/home/xhl/arkcompiler/test/semantics_nullish_overload_cases
```

使用脚本：

```text
/home/xhl/arkcompiler/test/run.sh
```

验证汇总：

```text
compile-fail: 2/2 符合预期
compile-pass: 5/6 符合预期
runtime:      6/6 符合预期
total:        13/14 符合预期
```

唯一不符合预期的用例：

```text
compile-pass/SEM_PASS_005_parent_static_type_keeps_parent_generic.ets
```

## 规范依据

相关 ArkTS 静态语言规范位置：

- `spec/semantics.md`：Override-Compatible Signatures
- `spec/semantics.md`：Overload Set for Class Instance Methods
- `spec/semantics.md`：Overload Set at Method Call
- `spec/types.md`：Nullish Types are not compatible with `Object`

关键规则推导：

1. override-compatible 要求两个方法的类型参数个数相同。
2. 父类方法 `testedMethod<A>(p: A)` 有 1 个类型参数。
3. 子类方法 `testedMethod(p: Object)` 没有类型参数。
4. 因此子类方法不应 override 父类泛型方法。
5. 通过父类静态类型 `Parent` 解析到的调用，运行期不应分派到非 override-compatible 的子类方法。
6. `null` / `undefined` 与 `Object` 不兼容，不能作为选择 `Object` overload 的依据。

## 建议开发排查方向

请重点检查是否错误地将：

```ts
Child.testedMethod(p: Object)
```

登记或处理成了：

```ts
Parent.testedMethod<A>(p: A)
```

的 override 实现。

建议排查点：

- 泛型方法与非泛型方法的 override-compatible 判断。
- 方法类型参数个数不一致时，是否仍参与 override 登记。
- 类型擦除或 effective signature 比较时，是否错误忽略了方法类型参数个数。
- 父类静态类型 receiver 的方法调用 lowering。
- 函数体内调用与顶层调用的 lowering 是否存在差异。
- 运行期 dispatch table 中是否错误建立了父类泛型方法到子类 `Object` 方法的映射。


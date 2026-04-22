# ArkTS 泛型实验性场景最小示例

本篇只覆盖实验性章节中与泛型直接相关的场景。

## 1. 显式 overload 中使用泛型

规范场景：

- 显式 overload 集合中的候选可以是泛型

最小正确示例：

```ts
function one<T>() {}
function two<T, U = string>() {}
```

最小错误示例：

```ts
// 这类场景的关键错误通常不是“不能写泛型”，而是候选筛选后无可调用目标
```

## 2. receiver 泛型函数

规范场景：

- function with receiver 可以是泛型

最小正确示例：

```ts
class C {}

function foo<T>(this: T, value: T): T {
  return value
}
```

最小错误示例：

```ts
class C {}

function foo<T>(this: T, value: T): T {
  return value
}

let c = new C()
foo<number>.call(c, 1) // 示例性错误：receiver 与显式类型参数不一致
```

## 3. 特殊静态机制不能依赖泛型类型参数

规范场景：

- 某些实验性静态调用机制不能声明在泛型类型上

最小正确示例：

```ts
class C {
  static $_invoke(p: int): int { return p }
}
```

最小错误示例：

```ts
class G<T> {
  static $_instantiate(factory: () => G<T>): G<T> { // 错误：静态方法不能访问泛型类型参数
    return factory()
  }
}
```

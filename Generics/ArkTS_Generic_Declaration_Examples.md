# ArkTS 泛型声明与实例化最小示例

本文按“规范场景 + 最小正确示例 + 最小错误示例”整理泛型声明与实例化。

## 1. 泛型类声明

规范场景：

- `class` 可以带类型参数，形成泛型类

最小正确示例：

```ts
class Box<T> {
  value: T

  constructor(value: T) {
    this.value = value
  }
}

let box = new Box<number>(1)
```

最小错误示例：

```ts
class Box<T> {
  value: T
}

let box: Box = new Box<number>(1) // 错误：把未实例化的泛型类当作具体类型使用
```

## 2. 泛型接口声明

规范场景：

- `interface` 可以带类型参数，形成泛型接口

最小正确示例：

```ts
interface Repo<T> {
  save(value: T): void
}

class NumberRepo implements Repo<number> {
  save(value: number): void {}
}
```

最小错误示例：

```ts
interface Repo<T> {
  save(value: T): void
}

class BadRepo implements Repo {
  save(value: number): void {}
}
```

## 3. 泛型类型别名

规范场景：

- `type alias` 可以带类型参数

最小正确示例：

```ts
type Pair<K, V> = {
  key: K
  value: V
}

let pair: Pair<string, number> = { key: "age", value: 18 }
```

最小错误示例：

```ts
type Pair<K, V> = {
  key: K
  value: V
}

let pair: Pair<string> = { key: "age", value: 18 } // 错误：缺少类型参数
```

## 4. 泛型函数声明

规范场景：

- `function` 可以带类型参数

最小正确示例：

```ts
function identity<T>(value: T): T {
  return value
}

let x = identity<number>(1)
```

最小错误示例：

```ts
function identity<T>(value: T): T {
  return value
}

let x: string = identity<number>(1) // 错误：实例化结果与目标类型不兼容
```

## 5. 泛型方法声明

规范场景：

- `method` 可以带自己的类型参数

最小正确示例：

```ts
class Util {
  id<T>(value: T): T {
    return value
  }
}

let u = new Util()
let x = u.id<number>(1)
```

最小错误示例：

```ts
class Util {
  id<T>(value: T): T {
    return value
  }
}

let u = new Util()
let x: string = u.id<number>(1) // 错误：返回类型不匹配
```

## 6. 泛型函数类型

规范场景：

- 可以把泛型函数本身作为类型使用

最小正确示例：

```ts
let f: <T>(p: T) => T
f = function <T>(p: T): T { return p }
```

最小错误示例：

```ts
let f: <T>(p: T) => T
f = function (p: number): number { return p } // 错误：不是泛型函数类型
```

## 7. 显式实例化

规范场景：

- 调用处显式写出类型参数

最小正确示例：

```ts
function id<T>(value: T): T {
  return value
}

let x = id<string>("ok")
```

最小错误示例：

```ts
function id<T>(value: T): T {
  return value
}

let x = id<string>(1) // 错误：实参与显式类型参数不兼容
```

## 8. 隐式实例化

规范场景：

- 不显式写类型参数，由上下文或实参推断

最小正确示例：

```ts
function id<T>(value: T): T {
  return value
}

let x = id(1)
```

最小错误示例：

```ts
function make<T>(): T {
  throw 0
}

let x = make() // 错误：没有信息推断 T
```

## 9. 依赖默认类型参数实例化

规范场景：

- 省略尾部类型参数，由默认值补齐

最小正确示例：

```ts
class Box<T = number> {
  value: T

  constructor(value: T) {
    this.value = value
  }
}

let x = new Box(1)
```

最小错误示例：

```ts
class Box<T = number> {
  value: T

  constructor(value: T) {
    this.value = value
  }
}

let x = new Box<string>(1) // 错误：显式实参与构造参数不兼容
```

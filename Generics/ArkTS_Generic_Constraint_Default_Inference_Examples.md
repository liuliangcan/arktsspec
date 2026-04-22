# ArkTS 泛型约束、默认值与推断最小示例

## 1. 默认约束等价于 `extends Any`

规范场景：

- 不写约束时，类型参数默认受 `Any` 约束
- 不能因此直接使用对象成员

最小正确示例：

```ts
function hold<T>(value: T): T {
  return value
}
```

最小错误示例：

```ts
function bad<T>(value: T): void {
  value.toString() // 错误：T 默认不是 Object 兼容类型，不能直接访问成员
}
```

## 2. 基类约束

规范场景：

- `T extends Base`

最小正确示例：

```ts
class Base {}
class Derived extends Base {}

class Box<T extends Base> {}

let x: Box<Derived> = new Box<Derived>()
```

最小错误示例：

```ts
class Base {}
class Other {}

class Box<T extends Base> {}

let x: Box<Other> = new Box<Other>() // 错误：Other 不满足约束
```

## 3. 联合类型约束

规范场景：

- `T extends A | B`

最小正确示例：

```ts
class A {}
class B {}

class Box<T extends A | B> {}

let x: Box<A> = new Box<A>()
```

最小错误示例：

```ts
class A {}
class B {}
class C {}

class Box<T extends A | B> {}

let x: Box<C> = new Box<C>() // 错误：C 不在约束范围内
```

## 4. `keyof` 约束

规范场景：

- 类型参数约束为某个类型的键集合

最小正确示例：

```ts
class A {
  f1: number = 0
  f2: string = ""
}

class KeyBox<T extends keyof A> {}

let x: KeyBox<"f1"> = new KeyBox<"f1">()
```

最小错误示例：

```ts
class A {
  f1: number = 0
}

class KeyBox<T extends keyof A> {}

let x: KeyBox<"f2"> = new KeyBox<"f2">() // 错误：键不存在
```

## 5. 后置类型参数依赖前置类型参数

规范场景：

- 后一个类型参数可以依赖前一个

最小正确示例：

```ts
class Base {}
class Derived extends Base {}

class G<T, S extends T> {}

let x: G<Base, Derived>
```

最小错误示例：

```ts
class Base {}
class Other {}

class G<T, S extends T> {}

let x: G<Base, Other> // 错误：Other 不是 Base 的子类型
```

## 6. 循环依赖非法

规范场景：

- 类型参数不能直接或间接循环依赖

最小正确示例：

```ts
class G<T, S extends T> {}
```

最小错误示例：

```ts
class G<T extends T> {} // 错误：循环依赖
```

## 7. 默认类型参数

规范场景：

- 类型参数可带默认值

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
class Bad<T = number, U> {} // 错误：有默认值的类型参数后面跟了无默认值参数
```

## 8. 默认值不能引用后定义的类型参数

规范场景：

- 当前类型参数默认值不能依赖后面的类型参数

最小正确示例：

```ts
class Good<T, U = T> {}
```

最小错误示例：

```ts
class Bad<T = U, U = number> {} // 错误：T 的默认值引用了后面的 U
```

## 9. 隐式实例化成功

规范场景：

- 实参与上下文足够时，可自动推断

最小正确示例：

```ts
function pair<T, U>(x: T, y: U): T {
  return x
}

let x = pair(1, "a")
```

最小错误示例：

```ts
function make<T>(): T {
  throw 0
}

let x = make() // 错误：缺少推断信息
```

## 10. 推断失败时显式补参

规范场景：

- 推断不出来或推断结果不满足约束时，要显式给类型参数

最小正确示例：

```ts
function make<T>(): T {
  throw 0
}

let x = make<number>()
```

最小错误示例：

```ts
class Box<T extends number> {}

let x = new Box(1) // 这里示例性表示“靠默认推断不足以满足约束场景时需显式补参”
```

注：

- 最后一例表达的是“规范要求在推断不足时改为显式实例化”的思路
- 具体报错形式取决于实际语境和编译器实现

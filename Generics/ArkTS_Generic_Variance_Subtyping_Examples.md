# ArkTS 泛型变型、子类型与通配语义最小示例

## 1. 默认不变

规范场景：

- 不带 `in` / `out` 的类型参数默认不变

最小正确示例：

```ts
class Box<T> {
  value: T

  constructor(value: T) {
    this.value = value
  }
}

let a: Box<number> = new Box<number>(1)
```

最小错误示例：

```ts
class Box<T> {
  value: T

  constructor(value: T) {
    this.value = value
  }
}

let a: Box<Object> = new Box<string>("x") // 错误：默认不变
```

## 2. `out` 协变

规范场景：

- `out T` 只能出现在输出位置

最小正确示例：

```ts
class Base {}
class Derived extends Base {}

class Producer<out T> {
  readonly value: T

  constructor(value: T) {
    this.value = value
  }

  get(): T {
    return this.value
  }
}

let p: Producer<Base> = new Producer<Derived>(new Derived())
```

最小错误示例：

```ts
class Producer<out T> {
  set(value: T): void {} // 错误：out 类型参数出现在输入位置
}
```

## 3. `in` 逆变

规范场景：

- `in T` 只能出现在输入位置

最小正确示例：

```ts
class Base {}
class Derived extends Base {}

class Consumer<in T> {
  put(value: T): void {}
}

let c: Consumer<Derived> = new Consumer<Base>()
```

最小错误示例：

```ts
class Consumer<in T> {
  get(): T { throw 0 } // 错误：in 类型参数出现在返回位置
}
```

## 4. `out` 字段必须只读

规范场景：

- `out T` 作为字段类型时，字段必须是 `readonly`

最小正确示例：

```ts
class Box<out T> {
  readonly value: T

  constructor(value: T) {
    this.value = value
  }
}
```

最小错误示例：

```ts
class Box<out T> {
  value: T // 错误：out 字段不是 readonly
}
```

## 5. function / method 类型参数不能写变型

规范场景：

- 函数和方法自己的类型参数不能带 `in` / `out`

最小正确示例：

```ts
function id<T>(value: T): T {
  return value
}
```

最小错误示例：

```ts
function id<out T>(value: T): T { // 错误：函数类型参数不能声明变型
  return value
}
```

## 6. 通配语义下只能安全读，不能安全写

规范场景：

- `instanceof` 之后，若具体实参未知，会产生类似 `X<*>` 的语义

最小正确示例：

```ts
class C {}

interface X<T extends C> {
  read(): T
}

function foo(o: Object): void {
  if (o instanceof X) {
    let x = o.read()
  }
}
```

最小错误示例：

```ts
class C {}

interface X<T extends C> {
  write(value: T): void
}

function foo(o: Object): void {
  if (o instanceof X) {
    o.write(new C()) // 错误：未知实例化不能安全写入
  }
}
```

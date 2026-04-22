# ArkTS 泛型交叉规则最小示例

## 1. 类类型参数不进入静态成员

规范场景：

- 类 / 接口类型参数作用域不包含静态成员

最小正确示例：

```ts
class Box<T> {
  value: T

  constructor(value: T) {
    this.value = value
  }
}
```

最小错误示例：

```ts
class Box<T> {
  static value: T // 错误：静态成员不能使用类类型参数
}
```

## 2. 类类型参数与方法类型参数同名但无关

规范场景：

- 类上的 `T` 与方法自己的 `T` 是两个不同类型参数

最小正确示例：

```ts
class Box<T> {
  id<T>(value: T): T {
    return value
  }
}
```

最小错误示例：

```ts
class Box<T> {
  take(value: T): void {}

  test<U>(value: U): void {
    this.take(value) // 错误：方法上的 U 不是类上的 T
  }
}
```

## 3. 导出的泛型不能使用未导出类型做默认值

规范场景：

- exported generic 的默认类型参数必须可导出

最小正确示例：

```ts
export class Arg {}

export function foo<T = Arg>(): void {}
```

最小错误示例：

```ts
class Arg {}

export function foo<T = Arg>(): void {} // 错误：默认类型参数引用了未导出类型
```

## 4. 导出的泛型不能使用未导出类型做约束

规范场景：

- exported generic 的约束类型必须可导出

最小正确示例：

```ts
export class Arg {}

export function foo<T extends Arg>(): void {}
```

最小错误示例：

```ts
class Arg {}

export function foo<T extends Arg>(): void {} // 错误：约束引用了未导出类型
```

## 5. 同一类实现同一泛型接口的不同实例化

规范场景：

- 类不能无冲突地同时承诺同一泛型接口的不同实例化

最小正确示例：

```ts
interface I<T> {
  take(value: T): void
}

class C implements I<number> {
  take(value: number): void {}
}
```

最小错误示例：

```ts
interface I<T> {
  take(value: T): void
}

class C implements I<number>, I<string> { // 错误：同一泛型接口的不同实例化
  take(value: number): void {}
}
```

## 6. override 受参数逆变和返回值协变约束

规范场景：

- 泛型相关方法在 override 时仍受签名兼容规则约束

最小正确示例：

```ts
class Base {}
class Derived extends Base {}

class A {
  foo(value: Base): Derived { throw 0 }
}

class B extends A {
  override foo(value: Base): Derived { throw 0 }
}
```

最小错误示例：

```ts
class Base {}
class Derived extends Base {}

class A {
  foo(value: Base): Derived { throw 0 }
}

class B extends A {
  override foo(value: Derived): Base { throw 0 } // 错误：参数 / 返回值方向都不兼容
}
```

## 7. 泛型实例化后可能产生重载等价冲突

规范场景：

- 泛型与非泛型并存时，实例化结果可能进入重载决议

最小正确示例：

```ts
function foo<T>(x: T): void {}
function foo(x: number): void {}
```

最小错误示例：

```ts
class Template<T> {
  foo(p: T): void {}
  foo(p: number): void {}
}

let t = new Template<number>()
t.foo(1) // 该场景需要注意实例化后重载等价，调用结果按文本顺序
```

注：

- 最后一例强调的是“危险场景”，不是简单语法错误
- 这里应结合重载决议和文本顺序一起理解

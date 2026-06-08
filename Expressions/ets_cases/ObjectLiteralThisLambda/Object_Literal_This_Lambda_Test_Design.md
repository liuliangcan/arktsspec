# Object Literal `this` in Lambda 测试设计

## 背景

历史问题：包含 `this` 的对象字面量方法放在 lambda 表达式体内时编译报错。开发已修复，需要补充逆向测试用例看护，防止对象字面量匿名类方法中的 `this` 在 lambda 作用域内被错误解析。

原始问题形态：

```ts
interface Pair18<T1, T2> {
  value1: T1
  value2: T2
  getValue1(): T1
  getValue2(): T2
}

let func1 = () => {
  const numberStringPair: Pair18<number, string> = {
    value1: 42,
    value2: 'Hello',
    getValue1() {
      return this.value1
    },
    getValue2() {
      return this.value2
    },
  }
}

func1()
```

## 规范依据

- `spec/expressions.md` / `Object Literal of Interface Type`：对象字面量可为 interface 创建匿名类；对象字面量方法中的 `this` 指向该匿名类对象。
- `spec/expressions.md` / ``this`` Expression：如果方法声明在 object literal 中，则 object literal 的类型是 `this` 的类型。
- `spec/expressions.md` / ``this`` Expression：lambda 中可以使用 `this` 的前提是 lambda 出现的上下文允许 `this`；其类型是声明所在 class/interface 的类型，而不是周围 object literal 类型。
- `spec/expressions.md` / `Lambda Body`：lambda 体内名称、`this`、`super` 的含义与周围上下文相同；方法中 lambda 使用周围实例成员时会捕获 `this`。

## 测试矩阵

```text
ObjectLiteralThisLambda
├─ 1. 已修复场景看护
│  └─ PASS：lambda 体内声明 interface object literal，object literal method 使用 this 访问字段
├─ 2. 普通函数体内 lambda
│  └─ PASS：function 内部 lambda 返回 object literal，object literal method 使用 this
├─ 3. class 实例方法内 lambda
│  ├─ PASS：lambda 体内 object literal method 的 this 指向 object literal
│  └─ PASS：object literal 字段 lambda 中 this 捕获外层 class 实例
├─ 4. 普通 object literal method
│  └─ PASS：非 lambda 包裹的 object literal method 使用 this
└─ 5. 非法 this 场景
   ├─ FAIL：顶层 object literal 字段 lambda 中使用 this
   └─ FAIL：普通函数体 object literal 字段 lambda 中使用 this
```

## 用例组织

- `compile-pass/`：编译并运行应成功，使用 `arktest.assertEQ` 校验返回值。
- `compile-fail/`：应编译失败，使用 `@expect-error` 标记 WSL 实际错误。


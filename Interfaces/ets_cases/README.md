# Interfaces ETS Cases

当前目录用于补充 ArkTS 静态规范中 interface 相关 ETS 用例。

## ambient-default-interface-object-literal

覆盖点：

- `declare interface` 中 `default` 方法导入后的语义。
- 对象字面量实现接口时，省略 default 方法是否允许。
- 方法简写与箭头函数属性两种对象字面量写法是否一致。
- ambient interface 与非 ambient interface 默认实现签名一致性。

规范依据：

- `spec/ambients.md`：ambient interface 中 `default` 方法表示非 ambient interface 中存在默认实现。
- `spec/expressions.md`：interface 类型对象字面量必须实现无默认实现的方法，有默认实现的方法可以省略。

## ambient-declaration-import-usage

覆盖点：

- 导入 `.d.ets` 中的 `declare class`、`declare function`、`declare const`、`declare let`。
- 导入 `.d.ets` 中的 `declare enum`、`declare namespace`、`type alias`。
- 导入泛型 `interface`、`class`、`function` 后实例化使用。
- 导入继承接口后，对象字面量必须实现继承来的非 default 方法。
- ambient 声明非法形式的负向诊断。

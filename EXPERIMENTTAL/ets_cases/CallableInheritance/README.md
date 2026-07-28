# Callable 特殊静态方法继承看护

本目录覆盖 callable class 的 `$_invoke`、`$_instantiate` 与类继承的交叉语义。

- `compile-pass/`：子类独立声明 callable 方法以及父子不同 callable 机制。
- `compile-fail/`：static 不继承、不参与 override、子类签名不回退父类。
- `runtime/`：验证父类与子类调用各自直接声明的方法。

规范核心：static members are not inherited；class static methods never override
superclass methods。因此这里的子类同名声明是新声明，不是 override。

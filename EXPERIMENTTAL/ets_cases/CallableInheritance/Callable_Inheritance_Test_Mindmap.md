# Callable 特殊静态方法继承测试脑图

```mermaid
mindmap
  root((Callable inheritance))
    static 不继承
      Child type call 不使用 Base invoke
      Child 显式调用不使用 Base invoke
      Child 显式调用不使用 Base instantiate
      三级继承不传播
    static 不 override
      override invoke 编译失败
      override instantiate 编译失败
      子类同名声明是新声明
    签名候选集截断
      Child invoke 不回退 Base 签名
      Child instantiate 不回退 Base 签名
    父子独立 callable
      Base invoke 与 Child invoke
      Base instantiate 与 Child instantiate
      Base invoke 与 Child instantiate
      Base instantiate 与 Child invoke
    调用验证
      type call
      显式特殊方法调用
      编译期类名决定目标
      不发生动态分派
```

## 覆盖结论

- `$_invoke`：两级与三级继承、显式调用、type call、签名回退、override、运行时目标。
- `$_instantiate`：显式调用、签名回退、override、父子各自 factory。
- 交叉：父类和子类选择不同 callable 机制时不应触发同类互斥检查。

# Callable 特殊静态方法继承验证报告

## 验证环境

- 日期：2026-07-22
- 编译器：Es2panda 0.1
- Build date：2026-07-19_15:00:57
- Commit：`b891b51cb1e1924c24934bbb5772a163486afb6c`
- WSL 目录：`/home/xhl/arkcompiler/test/callable_inheritance_ets_cases`
- 汇总日志：`callable_inheritance_run_summary.tsv`

## 汇总

| 分组 | 用例数 | 符合预期 | 不符合预期 |
|---|---:|---:|---:|
| compile-pass | 5 | 3 | 2 |
| compile-fail | 8 | 2 | 6 |
| runtime | 4 | 2 | 2 |
| 合计 | 17 | 7 | 10 |

## 符合预期

- 父子分别直接声明同名或不同签名 `$_invoke` 时可独立调用。
- Leaf 直接声明自己的 `$_invoke` 后可 callable。
- 父子分别直接声明 `$_instantiate` 时可创建各自类型。
- `static override $_invoke` 与 `static override $_instantiate` 均实际报：
  `ESE0077 Invalid method modifier(s): a static method can't have abstract, final or override modifier.`

## 问题一：special static 方法被错误继承

规范规定 superclass static members 不被 subclass 继承。以下预期编译失败的用例实际均编译运行成功：

- `CALLABLE_INHERIT_FAIL_001_child_does_not_inherit_invoke_type_call.ets`
- `CALLABLE_INHERIT_FAIL_002_child_does_not_inherit_invoke_explicit_call.ets`
- `CALLABLE_INHERIT_FAIL_003_child_invoke_no_base_signature_fallback.ets`
- `CALLABLE_INHERIT_FAIL_006_leaf_does_not_inherit_root_invoke.ets`
- `CALLABLE_INHERIT_FAIL_007_child_does_not_inherit_instantiate_explicit_call.ets`
- `CALLABLE_INHERIT_FAIL_008_child_instantiate_no_base_signature_fallback.ets`

实际实现不仅允许子类调用父类 special static 方法，还会在子类已有自己的签名时回退匹配父类签名，且错误行为可跨多级继承传播。

## 问题二：父子采用不同 callable 机制被误报互斥冲突

父类 static 方法不继承，因此下列组合都应合法：

- Base 定义 `$_invoke`，Child 直接定义 `$_instantiate`。
- Base 定义 `$_instantiate`，Child 直接定义 `$_invoke`。

当前编译器错误报告：

```text
ESE0221: Static $_invoke method and static $_instantiate method both exist
in class/interface Child is not allowed.
```

受影响用例：

- `CALLABLE_INHERIT_PASS_003_base_invoke_child_instantiate.ets`
- `CALLABLE_INHERIT_PASS_004_base_instantiate_child_invoke.ets`
- `CALLABLE_INHERIT_RT_002_base_invoke_child_instantiate.ets`
- `CALLABLE_INHERIT_RT_003_base_instantiate_child_invoke.ets`

## 根因推断

上述两组现象高度相关：callable 检查和 special method lookup 可能沿 superclass 链收集 static `$_invoke`/`$_instantiate`，没有执行 ArkTS static member inheritance cutoff。该行为同时造成错误继承、签名回退和 ESE0221 误报。

## 结论

新增用例确认 `$_invoke` 与 `$_instantiate` 都受到同一静态继承链问题影响。`override` 修饰符检查正确，但 callable 方法查找与互斥检查不符合 static members are not inherited 的规范要求，需反馈开发修复。

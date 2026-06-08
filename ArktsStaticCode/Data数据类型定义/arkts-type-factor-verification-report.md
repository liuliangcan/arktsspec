# ArkTS 类型全集因子修正验证记录

验证环境：WSL，`/home/xhl/arkcompiler/test/latest_runtime_core/static_core/out_latest3/bin/es2panda`

验证命令：

```bash
es2panda --extension=ets --opt-level=2 <file.ets>
```

## 正向全集文件

文件：[arkts-data-types-complete.ets](./arkts-data-types-complete.ets)

结果：编译通过。

备注：存在两条原有 warning，不影响本次类型因子修正。

```text
Warning W670214: This cast can be excessive because it always succeeds
Warning W670214: This cast can be excessive because it always succeeds
```

## 负向类型因子

文件：[TYPE_FACTOR_FAIL_001_intersection_type_not_supported.ets](./compile-fail/TYPE_FACTOR_FAIL_001_intersection_type_not_supported.ets)

结果：按预期编译失败。

```text
Syntax error ESY145527: Intersection types are not supported, use inheritance instead!
```

文件：[TYPE_FACTOR_FAIL_002_inline_object_type_not_supported.ets](./compile-fail/TYPE_FACTOR_FAIL_002_inline_object_type_not_supported.ets)

结果：按预期编译失败。

```text
Syntax error ESY177354: Using object literals to declare types in place is not supported. Please declare types and interfaces explicitly!
```

## 结论

`T & U` 交叉类型和 `{ field: T }` 内联对象类型声明不应放入正向类型全集，应作为“不支持/负向测试因子”维护。正向全集使用 `interface extends`、显式 `interface` 或 `class` 替代。

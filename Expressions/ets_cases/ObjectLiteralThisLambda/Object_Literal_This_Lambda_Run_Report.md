# Object Literal `this` in Lambda 验证报告

## 验证环境

- 本地目录：`Expressions/ets_cases/ObjectLiteralThisLambda`
- WSL 编译器：`/home/xhl/arkcompiler/runtime_core/static_core/out/bin/es2panda`
- 编译参数：`--opt-level=2 --extension=ets`

## 验证结果

```text
compile-pass: 5/5 编译通过
compile-fail: 2/2 按预期编译失败
```

## 正向用例

- `OBJ_THIS_LAMBDA_PASS_001_pair_methods_inside_lambda.ets`：历史修复场景看护。lambda 体内声明 interface object literal，object literal method 使用 `this` 访问字段，编译通过。
- `OBJ_THIS_LAMBDA_PASS_002_function_nested_lambda_returns_object.ets`：普通函数返回 lambda，lambda 内创建 object literal，method 中 `this` 指向 object literal 匿名类，编译通过。
- `OBJ_THIS_LAMBDA_PASS_003_class_method_lambda_object_method_this.ets`：class instance method 内 lambda 创建 object literal，object method 中 `this` 指向 object literal，编译通过。
- `OBJ_THIS_LAMBDA_PASS_004_object_field_lambda_captures_class_this.ets`：class instance method 内 object literal 字段 lambda 使用 `this` 捕获外层 class 实例，编译通过。
- `OBJ_THIS_LAMBDA_PASS_005_object_method_this_without_lambda.ets`：非 lambda 包裹的 object literal method 使用 `this`，编译通过。

## 负向用例

- `OBJ_THIS_LAMBDA_FAIL_001_top_level_field_lambda_this.ets`：字段 lambda 中访问 `this.value`，但接口类型 `ObjThisLambdaFail001Action` 无 `value` 属性，实际错误：`ESE0087 Property 'value' does not exist on type 'ObjThisLambdaFail001Action'`。
- `OBJ_THIS_LAMBDA_FAIL_002_function_field_lambda_this.ets`：普通函数体内字段 lambda 同样访问不存在的 `this.value`，实际错误：`ESE0087 Property 'value' does not exist on type 'ObjThisLambdaFail002Action'`。

## 结论

历史问题“object literal method 使用 `this`，且 object literal 位于 lambda 表达式体内时报错”已通过 `OBJ_THIS_LAMBDA_PASS_001_pair_methods_inside_lambda.ets` 固化为回归用例。

当前新增用例覆盖了两类 `this` 语义：

- object literal method 中的 `this` 指向 object literal 匿名类对象。
- class instance method 内 object literal 字段 lambda 中的 `this` 可以捕获外层 class 实例。

未发现新的 `KNOWN_ISSUE`。


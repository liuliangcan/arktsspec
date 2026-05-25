# ArkTS lambda子类型规范化验证报告

## 验证环境

- WSL目录：`/home/xhl/arkcompiler/test/lambda_subtype_cases`
- 编译器：`/home/xhl/arkcompiler/runtime_core/static_core/out/bin/es2panda`
- 编译参数：`--opt-level=2 --extension=ets`

## 正向用例

`compile-pass` 目录下 9 个 `.ets` 文件均编译通过。

## 负向用例结果

- `LAMBDA_SUBTYPE_FAIL_001_lambda_parameter_type_not_inferred.ets`：`ESE0132 The type of parameter 'p' cannot be inferred`
- `LAMBDA_SUBTYPE_FAIL_002_return_type_not_covariant.ets`：`ESE0318 Type '((p1: LambdaSubFail002Base) => LambdaSubFail002Base)' cannot be assigned to type '((p1: LambdaSubFail002Base) => LambdaSubFail002Derived)'`
- `LAMBDA_SUBTYPE_FAIL_003_parameter_type_not_contravariant.ets`：`ESE0318 Type '((p1: LambdaSubFail003Derived) => LambdaSubFail003Base)' cannot be assigned to type '((p1: LambdaSubFail003Base) => LambdaSubFail003Base)'`
- `LAMBDA_SUBTYPE_FAIL_004_too_many_parameters.ets`：`ESE0318 Type '((p1: Int) => Int)' cannot be assigned to type '(() => Int)'`
- `LAMBDA_SUBTYPE_FAIL_005_optional_target_mandatory_source.ets`：`ESE0318 Type '((p1: Int) => undefined)' cannot be assigned to type '((p1: Int|undefined, p2: String|undefined) => undefined)'`
- `LAMBDA_SUBTYPE_FAIL_006_function_superinterface_direct_call.ets`：`ESE0002 Type 'Function' has no call signatures.`
- `LAMBDA_SUBTYPE_FAIL_007_union_function_type_without_parentheses.ets`：`ESY113981 Using '() => string | int' function type notation in a union causes ambiguity.`
- `LAMBDA_SUBTYPE_FAIL_008_different_function_union_direct_call.ets`：`ESE0289 This expression is not callable.`
- `LAMBDA_SUBTYPE_FAIL_009_rest_parameter_required_by_target.ets`：`ESE0318 Type '((p1: Int, ...p2: Array<Int>) => Int)' cannot be assigned to type '((p1: Int, p2: Int) => Int)'`

## 说明

`LAMBDA_SUBTYPE_PASS_004_fewer_parameters_subtype.ets` 使用函数参数上下文验证“源函数参数更少”规则，避免变量初始化后编译器保留 lambda 实际参数个数导致直接双实参调用失败。

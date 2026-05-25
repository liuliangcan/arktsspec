# ArkTS lambda子类型规范化验证报告

## 验证环境

- WSL目录：`/home/xhl/arkcompiler/test/lambda_subtype_cases`
- 编译器：`/home/xhl/arkcompiler/runtime_core/static_core/out/bin/es2panda`
- 编译参数：`--opt-level=2 --extension=ets`

## 正向用例

`compile-pass` 目录下 14 个 `.ets` 文件均编译通过。

本次补充并验证通过的正向用例：

- `LAMBDA_SUBTYPE_PASS_010_function_type_variable_assignment.ets`
- `LAMBDA_SUBTYPE_PASS_011_nested_function_return_type.ets`
- `LAMBDA_SUBTYPE_PASS_012_nested_callback_parameter_type.ets`
- `LAMBDA_SUBTYPE_PASS_013_rest_element_type_contravariant.ets`
- `LAMBDA_SUBTYPE_PASS_014_generic_function_type_alias_variance.ets`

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
- `LAMBDA_SUBTYPE_FAIL_010_function_type_variable_assignment_reverse.ets`：`ESE0318 Type '((p1: LambdaSubFail010Derived) => LambdaSubFail010Base)' cannot be assigned to type '((p1: LambdaSubFail010Base) => LambdaSubFail010Base)'`
- `LAMBDA_SUBTYPE_FAIL_011_nested_function_return_type_reverse.ets`：`ESE0318 Type '(() => ((p1: LambdaSubFail011Derived) => LambdaSubFail011Base))' cannot be assigned to type '(() => ((p1: LambdaSubFail011Base) => LambdaSubFail011Base))'`
- `LAMBDA_SUBTYPE_FAIL_012_nested_callback_parameter_type_reverse.ets`：`ESE0318 Type '((p1: ((p1: LambdaSubFail012Base) => LambdaSubFail012Derived)) => Int)' cannot be assigned to type '((p1: ((p1: LambdaSubFail012Derived) => LambdaSubFail012Base)) => Int)'`
- `LAMBDA_SUBTYPE_FAIL_013_rest_element_type_not_contravariant.ets`：`ESE0318 Type '((p1: LambdaSubFail013Derived, ...p2: Array<LambdaSubFail013Derived>) => LambdaSubFail013Base)' cannot be assigned to type '((p1: LambdaSubFail013Base, ...p2: Array<LambdaSubFail013Base>) => LambdaSubFail013Base)'`
- `LAMBDA_SUBTYPE_FAIL_014_union_function_subtype_not_narrowed.ets`：`ESE0318 Type '(((p1: LambdaSubFail014Base) => LambdaSubFail014Derived))|(((p1: LambdaSubFail014Derived) => LambdaSubFail014Base))' cannot be assigned to type '((p1: LambdaSubFail014Base) => LambdaSubFail014Derived)'`

## 说明

`LAMBDA_SUBTYPE_PASS_004_fewer_parameters_subtype.ets` 使用函数参数上下文验证“源函数参数更少”规则，避免变量初始化后编译器保留 lambda 实际参数个数导致直接双实参调用失败。

`LAMBDA_SUBTYPE_PASS_013_rest_element_type_contravariant.ets` 中 rest 元素类型保持一致，仅验证普通参数逆变与 rest 参数共同出现时仍可通过；`LAMBDA_SUBTYPE_FAIL_013_rest_element_type_not_contravariant.ets` 固定 rest 元素类型不兼容时的失败行为。

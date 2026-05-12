# ArkTS 泛型约束与 5.2.3 隐式泛型实例化测试报告

## 测试范围

- 目录：`Generics/Generic_Constraints_5_2_3`
- 规范来源：`spec/generics.md`
- 用例分组：
  - `compile-pass`
  - `compile-fail`

## 执行方式

- 同步目录：`/home/xhl/arkcompiler/test/generic_constraints_5_2_3_cases`
- 执行脚本：`run_generic_constraints_cases_wsl.sh`
- 底层运行器：`/home/xhl/arkcompiler/test/run.sh`

## 测试结果

- 总数：`34`
- 结果符合预期：`32`
- 结果不符合预期：`2`

分组统计：

- `compile-pass`：`18`，匹配 `16`，不匹配 `2`
- `compile-fail`：`16`，匹配 `16`，不匹配 `0`

汇总文件：

- `/home/xhl/arkcompiler/test/generic_constraints_5_2_3_cases/generic_constraints_5_2_3_summary.tsv`

## 已知待确认问题

- `GC_PASS_009_method_default_fallback_under_constraint.ets`
  - 设计意图：验证 5.2.3 中方法默认类型参数在无推断源时回落到外层类型参数。
  - 当前结果：编译失败。
  - 主要报错：`Type 'T' cannot be assigned to type 'Derived'`

- `GC_PASS_018_generic_method_explicit_type_argument_satisfied.ets`
  - 设计意图：验证显式方法类型实参满足方法级约束时应编译通过。
  - 当前结果：编译失败。
  - 主要报错：
    - `No matching call signature for keep(Derived)`
    - `Type argument 'Derived' should be a subtype of 'T' constraint`

## 结论

- 当前批次生成的泛型约束专项用例已经可以稳定跑通。
- 除上述 2 个待确认问题外，其余 `32` 个用例均与预期一致。
- 这 2 个问题更接近“规范预期与当前工具链行为不一致”，暂不建议改写为其他语义后替代。

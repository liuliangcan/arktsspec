# Union Normalization Class / Interface 验证报告

## 验证环境

- WSL 目录：`/home/xhl/arkcompiler/test/union_normalization_ets_cases`
- 运行脚本：`/home/xhl/arkcompiler/test/run.sh`
- 负向编译器：`/home/xhl/arkcompiler/runtime_core/static_core/out/bin/es2panda`

## 正向用例结果

| 用例 | 预期 | 实际 | 结论 |
| --- | --- | --- | --- |
| `UNION_NORM_CI_PASS_001_base_derived_common_and_narrow.ets` | 编译运行成功 | 编译运行成功 | 通过 |
| `UNION_NORM_CI_PASS_002_derived_union_assign_to_base.ets` | 编译运行成功 | 编译运行成功 | 通过 |
| `UNION_NORM_CI_PASS_003_impl_union_assign_to_interface.ets` | 编译运行成功 | 编译运行成功 | 通过 |
| `UNION_NORM_CI_PASS_004_interface_union_common_method.ets` | 编译运行成功 | 编译运行成功 | 通过 |
| `UNION_NORM_CI_PASS_005_class_interface_common_method.ets` | 编译运行成功 | 编译运行成功 | 通过 |

## 负向用例结果

| 用例 | 预期 | WSL 实际错误 | 结论 |
| --- | --- | --- | --- |
| `UNION_NORM_CI_FAIL_001_derived_only_member_on_base_union.ets` | 编译失败 | `ESE0087: Property 'bar' does not exist on type 'UnionNormCiFail001Base'` | 符合预期 |
| `UNION_NORM_CI_FAIL_002_base_to_derived_union.ets` | 编译失败 | `ESE0091: Type 'UnionNormCiFail002Base' is not compatible with ... 'UnionNormCiFail002Derived1|UnionNormCiFail002Derived2'` | 符合预期 |
| `UNION_NORM_CI_FAIL_003_interface_to_impl_union.ets` | 编译失败 | `ESE0091: Type 'UnionNormCiFail003Runner' is not compatible with ... 'UnionNormCiFail003Impl1|UnionNormCiFail003Impl2'` | 符合预期 |
| `UNION_NORM_CI_FAIL_004_interface_union_non_common_method.ets` | 编译失败 | `ESE0244: Member type must be the same for all union objects.` 和 `ESE0087` | 符合预期 |
| `UNION_NORM_CI_FAIL_005_class_interface_non_common_method.ets` | 编译失败 | `ESE0244: Member type must be the same for all union objects.` 和 `ESE0087` | 符合预期 |

## 结论

当前工具链在 class / interface union 场景下符合本组规范预期：

- `Base | Derived` 没有被错误折叠为 `Base`。
- `Derived1 | Derived2` 可赋值给公共父类。
- `Impl1 | Impl2` 可赋值给公共接口。
- union 公共成员访问可用，非公共成员访问会被拒绝。
- `instanceof` 收窄后可访问派生类成员。

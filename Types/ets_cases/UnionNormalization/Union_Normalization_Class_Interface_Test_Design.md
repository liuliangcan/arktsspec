# Union Normalization Class / Interface 测试设计

## 1. 测试目标

补充 ArkTS 静态规范中联合类型归一化在 class / interface 场景下的覆盖，重点验证：

- `Base | Derived` 不因继承关系归一化为 `Base`。
- `Interface | Impl` 不因实现关系归一化为 `Interface`。
- `Derived1 | Derived2` 可整体赋值给公共父类或公共接口。
- 父类/接口不能反向赋值给更窄的实现类 union。
- union 只能访问所有成员类型都具备的公共成员。
- `instanceof` 可以对 class union 进行类型收窄，收窄后访问派生类成员。

## 2. 规范依据

依据 `spec/types.md` 的 `Union Types Normalization`：

- 联合类型归一化会展平嵌套 union、展开非递归 type alias、去重、移除被 `string` 覆盖的 string literal、移除 `never`。
- 规范示例明确说明：`Base | Derived` 不归一化，保持 `Base | Derived`。

依据 `spec/semantics.md` 的 `Subtyping for Union Types`：

- union `U1 | ... | Un` 是 `T` 的子类型，当每个 `Ui` 都是 `T` 的子类型。
- `T` 是 union 的子类型，当 `T` 是 union 中某个成员类型的子类型。

依据 `spec/types.md` 的 `Access to Common Union Members`：

- union 变量只能访问所有成员类型都共同具备且可访问的成员。

## 3. 正向覆盖

| 用例 | 覆盖点 | 预期 |
| --- | --- | --- |
| `UNION_NORM_CI_PASS_001_base_derived_common_and_narrow.ets` | `Base | Derived` 保持 union，公共成员访问，`instanceof` 收窄访问派生成员 | 编译运行成功 |
| `UNION_NORM_CI_PASS_002_derived_union_assign_to_base.ets` | `Derived1 | Derived2` 每个成员都是 `Base` 子类型，可赋值给 `Base` | 编译运行成功 |
| `UNION_NORM_CI_PASS_003_impl_union_assign_to_interface.ets` | `Impl1 | Impl2` 每个成员都实现同一接口，可赋值给接口类型 | 编译运行成功 |
| `UNION_NORM_CI_PASS_004_interface_union_common_method.ets` | `I1 | I2` 都有同名同签名公共方法，可访问公共方法 | 编译运行成功 |
| `UNION_NORM_CI_PASS_005_class_interface_common_method.ets` | class/interface 混合 union 具备共同方法，可访问共同方法 | 编译运行成功 |

## 4. 负向覆盖

| 用例 | 覆盖点 | 预期 |
| --- | --- | --- |
| `UNION_NORM_CI_FAIL_001_derived_only_member_on_base_union.ets` | `Base | Derived` 不能直接访问只存在于 `Derived` 的成员 | 编译失败 |
| `UNION_NORM_CI_FAIL_002_base_to_derived_union.ets` | `Base` 不能赋值给 `Derived1 | Derived2` | 编译失败 |
| `UNION_NORM_CI_FAIL_003_interface_to_impl_union.ets` | 接口类型不能赋值给具体实现类 union | 编译失败 |
| `UNION_NORM_CI_FAIL_004_interface_union_non_common_method.ets` | interface union 不能访问非公共方法 | 编译失败 |
| `UNION_NORM_CI_FAIL_005_class_interface_non_common_method.ets` | class/interface 混合 union 不能访问非公共成员 | 编译失败 |

## 5. 风险点

如果编译器错误地把 `Base | Derived` 归一化为 `Base`，可能导致：

- `Derived` 独有成员访问错误诊断不稳定。
- `instanceof Derived` 收窄后无法正确恢复派生类型。
- 反向赋值规则被错误放宽。

如果编译器错误地把 `Impl | Interface` 归一化为 `Interface`，可能导致对象实际类型信息与 union 静态类型不一致，影响公共成员访问和收窄行为。

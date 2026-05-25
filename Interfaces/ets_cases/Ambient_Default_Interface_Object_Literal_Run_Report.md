# Ambient Interface Default Method 与对象字面量运行报告

## 验证环境

- WSL 目录：`/home/xhl/arkcompiler/test/interface_ets_cases`
- 脚本：`/home/xhl/arkcompiler/test/run.sh`
- 说明：当前脚本按单 `.ets` 文件编译并执行，只在 `ark` 启动时加载当前用例生成的 `.abc` 和标准库，不会自动加载被 `import './*.d.ets'` 声明文件描述的非 ambient 实现模块。

## 当前验证结果

| 用例 | 预期 | WSL 单文件脚本结果 | 结论 |
| --- | --- | --- | --- |
| `AMBIENT_IFACE_PASS_001_import_default_method_object_literal.ets` | 编译通过；多模块运行环境下断言通过 | 编译通过，运行阶段 `LinkerVerificationError`，找不到声明文件对应模块类 | 单文件脚本限制，需多模块加载环境验证运行 |
| `AMBIENT_IFACE_PASS_002_override_default_method_object_literal.ets` | 编译运行成功 | 编译运行成功 | 通过 |
| `AMBIENT_IFACE_PASS_003_local_default_method_object_literal.ets` | 编译运行成功 | 编译运行成功 | 通过 |

## 负向用例验证结果

| 用例 | WSL 实际错误 | 结论 |
| --- | --- | --- |
| `AMBIENT_IFACE_FAIL_001_declare_method_body.ets` | `ESE0083: Native, Abstract and Declare methods cannot have body.` | 符合预期 |
| `AMBIENT_IFACE_FAIL_002_missing_non_default_method.ets` | `ESE0256: Interface has methods` | 符合预期，错误信息较泛化 |
| `AMBIENT_IFACE_FAIL_003_new_method_in_object_literal.ets` | `ESE0065: type I1 has no property named extra` | 符合预期 |
| `AMBIENT_IFACE_FAIL_004_default_signature_mismatch.ets` | `ESE0370: Merging declarations is not supported...` 和 `ESE0351: Variable 'I1' has already been declared.` | 当前单文件验证命中重复声明限制；跨文件 `.d.ets` 与非 ambient 实现签名一致性仍建议在构建系统层补充验证 |

## `AMBIENT_IFACE_PASS_001` 说明

该用例刻意保留开发补充的写法：

```ets
import { I1, I2 } from './AMBIENT_IFACE_PASS_001_declare.d.ets'
```

其目标是验证 `.d.ets` 中：

```ets
default foo(s: string): string
```

能否使对象字面量只实现 `foo1` / `foo2`，并在调用 `foo` 时使用接口默认实现。

为了表达 ambient declaration 对非 ambient 实现的要求，已同时补充：

- `AMBIENT_IFACE_PASS_001_declare.d.ets`
- `AMBIENT_IFACE_PASS_001_declare.ets`

其中 `.d.ets` 是声明文件，`.ets` 是同名非 ambient 接口实现文件。单文件脚本无法完整模拟多模块运行加载，因此该用例目前主要用于编译期语义验证；运行期应在支持同时加载声明对应实现模块的环境中验证。

## 已覆盖结论

- 本地非 ambient interface 默认方法对象字面量省略 default 方法：通过。
- 对象字面量显式覆写 default 方法：通过。
- 方法简写和箭头函数属性两种写法：本地 interface 场景通过。
- `.d.ets` 导入场景：编译通过，运行受当前脚本多模块加载能力限制。

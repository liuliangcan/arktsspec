# ArkTS Any 测试报告

## 1. 测试范围

本报告对应 `Types/ets_cases` 目录下的 `Any` 类型专项测试集。

当前测试集结构：

- `compile-pass`
- `compile-fail`
- `runtime`

说明：

- 已删除与 `Any` 弱相关、主要属于通用 `async/await` 语义的用例。
- 已保留与 `Any` 直接相关的异步用例：
  - `ANY_RT_050`
  - `ANY_RT_053`
  - `ANY_RT_054`
  - `ANY_RT_055`

## 2. 执行方式

Windows 侧脚本：

- `C:\Users\Administrator\Desktop\arkts-spec\Types\run_any_cases_wsl.sh`

WSL 执行目标目录：

- `/home/xhl/arkcompiler/test/any_ets_cases`

执行逻辑：

1. 将 `Types/ets_cases` 拷贝到 `/home/xhl/arkcompiler/test/any_ets_cases`
2. 对每个 `.ets` 文件调用 `/home/xhl/arkcompiler/test/run.sh`
3. 记录 `expected / actual / rc / match`
4. 生成汇总文件

WSL 汇总文件：

- `/home/xhl/arkcompiler/test/any_ets_cases/any_run_summary.tsv`

## 3. 测试结果

本轮最终统计结果如下：

- 总用例数：`117`
- 结果符合预期：`115`
- 结果不符合预期：`2`

分组统计：

- `compile-pass`：`48`，匹配 `48`，不匹配 `0`
- `runtime`：`56`，匹配 `56`，不匹配 `0`
- `compile-fail`：`13`，匹配 `11`，不匹配 `2`

## 4. 已修复问题

本轮已修复：

- `ANY_PASS_064_any_array_accepts_mixed_values.ets`
- `ANY_RT_064_any_array_accepts_mixed_values.ets`

问题原因：

- 原用例使用空数组后直接按索引赋值，触发运行时 `RangeError: Out of bounds`

修复方式：

- 改为直接使用混合字面量初始化：
  - `[1, "a", true]`

修复后结果：

- `compile-pass` 全通过
- `runtime` 全通过

## 5. 剩余已知问题

当前剩余 2 个不匹配用例，已按“待与开发确认”处理：

- `ANY_FAIL_039_nonnullable_reject_null.ets`
- `ANY_FAIL_040_nonnullable_reject_undefined.ets`

设计预期：

- 这两个用例原设计为 `compile-fail`

当前工具链实际行为：

- 编译成功
- 反汇编成功
- 运行成功

处理结论：

- 暂不修改这两个用例预期分类
- 作为 `NonNullable<Any>` 相关已知问题保留
- 待与编译器/语言开发确认后再决定是否调整测试预期

## 6. 结论

除 `ANY_FAIL_039` 和 `ANY_FAIL_040` 这两个待确认问题外，其余 `Any` 类型专项测试用例均已达到预期：

- `compile-pass`：全部符合预期
- `runtime`：全部符合预期
- 仅 `compile-fail` 中 2 个用例存在规范预期与当前工具链行为不一致

当前该测试集可以作为 `Any` 类型专项回归测试基础版本使用。

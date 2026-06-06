# ArkTS CONTEXTS AND CONVERSIONS ETS 用例目录

目录分层：

- `compile-pass/`：应编译通过（110 个用例）
- `compile-fail/`：应编译失败（65 个用例）
- `compile-warn/`：应编译通过但应有告警（3 个用例）
- `runtime/`：应编译通过并验证运行时行为（91 个用例）

当前已生成用例，覆盖：

- 赋值类上下文（声明/赋值/调用/返回/复合字面量）
- 字符串运算符上下文（所有数值类型/boolean/null/undefined/枚举/char+字符串）
- 数值运算符上下文（一元/二元/位运算/关系/相等比较中的隐式宽化）
- char 类型关系/相等比较转换（char vs byte/int/long/float/double）
- 宽化数值转换矩阵（byte→short→int→long→float→double 完整覆盖）
- 宽化数值到联合类型（含歧义场景）
- 枚举到数值/string 类型转换
- 数值强制转换（浮点→整数/整数截断/NaN/Infinity/变号）
- char 类型隐式转换限制（不能隐式转 byte/short/int/string）
- 跨特性集成场景


## Current audited counts and warning policy

- compile-pass: 110 cases
- compile-fail: 65 cases
- compile-warn: 3 exploratory implementation-diagnostic cases; they must compile, and the conversion spec does not mandate warnings for them.
- runtime: 91 cases

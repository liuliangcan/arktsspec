# ArkTS ENUMERATIONS ETS 用例目录

目录分层：

- `compile-pass/`：应编译通过
- `compile-fail/`：应编译失败
- `compile-warn/`：应编译通过但应有告警
- `runtime/`：应编译通过并验证运行时行为

当前已生成首批代表性用例，优先覆盖：

- 枚举基本声明
- 基类型推断
- `string` 基类型
- `const enum` 限制
- 成员重名
- 推断失败
- 非整数基类型缺省初始化
- 非常量初始化器后的缺省成员
- 不同枚举相等比较告警
- `values()` / `getValueOf()` / `fromValue()` / 重复值最后成员优先


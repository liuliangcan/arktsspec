# ArkTS Enum 底层类型约束 — 全量测试设计脑图

---

## 文本脑图

```
ArkTS Enum 底层类型约束测试设计 (54 用例)
│
├── 核心约束规则
│   ├── 约束1: Enum 底层类型隐式推断白名单仅 int / string
│   │   └── long / double / float 等必须显式注解底层类型，否则编译报错
│   ├── 约束2: 禁止 const enum → 编译期报错 (CTE)
│   └── 约束3: 禁止浮点类型值 (double/float) 作为 enum 成员
│
├── T1: 隐式推断合法场景 (int / string) — 8 用例
│   ├── T1-01: 纯 int 字面量 → PASS
│   ├── T1-02: int 无显式赋值 (自动递增) → PASS
│   ├── T1-03: 纯 string 字面量 → PASS
│   ├── T1-04: int 含负数 → PASS
│   ├── T1-05: int32 边界值 (±2147483648) → PASS
│   ├── T1-06: 空 enum → PASS
│   ├── T1-07: 单成员 int → PASS
│   └── T1-08: 单成员 string → PASS
│
├── T2: long 类型隐式推断 → 必须报错 — 7 用例
│   ├── T2-01: long 字面量隐式推断 → FAIL (需显式注解)
│   ├── T2-02: long 负值隐式推断 → FAIL
│   ├── T2-03: long 最大值 (9223372036854775807n) → FAIL
│   ├── T2-04: long 最小值 (-9223372036854775808n) → FAIL
│   ├── T2-05: long 零值 (0n) 隐式推断 → FAIL
│   ├── T2-06: int 与 long 混合 (无显式注解) → FAIL
│   └── T2-07: string 与 long 混合 (无显式注解) → FAIL
│
├── T3: double / float 类型隐式推断 → 必须报错 — 7 用例
│   ├── T3-01: double 字面量隐式推断 → FAIL
│   ├── T3-02: float 字面量隐式推断 → FAIL
│   ├── T3-03: double 科学计数法 → FAIL
│   ├── T3-04: double 零值 (0.0) → FAIL
│   ├── T3-05: int 与 double 混合 → FAIL
│   ├── T3-06: string 与 double 混合 → FAIL
│   └── T3-07: 仅含 double 整数值 (1.0, 2.0) → FAIL
│
├── T4: 显式注解 long 底层类型 → 合法 — 5 用例
│   ├── T4-01: 显式注解 long → PASS
│   ├── T4-02: 显式注解 long 含负值 → PASS
│   ├── T4-03: 显式注解 long 自动递增 → PASS
│   ├── T4-04: 显式注解 long 最大值 → PASS
│   └── T4-05: 显式注解 long 最小值 → PASS
│
├── T5: 显式注解 double 底层类型 — 3 用例
│   ├── T5-01: 显式注解 double → FAIL (浮点禁用，显式不豁免)
│   ├── T5-02: 显式注解 float → FAIL
│   └── T5-03: 显式注解 number → FAIL
│
├── T6: const enum 禁用 (CTE) — 10 用例
│   ├── T6-01: 基础 const enum 声明 → CTE
│   ├── T6-02: const enum 含 string 值 → CTE
│   ├── T6-03: const enum 无初始值 → CTE
│   ├── T6-04: const enum 含 long 值 → CTE
│   ├── T6-05: const enum 导出 (export const enum) → CTE
│   ├── T6-06: const enum 在模块中使用 (import) → CTE
│   ├── T6-07: const enum 在 switch 中 → CTE
│   ├── T6-08: const enum 在函数参数中 → CTE
│   ├── T6-09: const enum 在类字段中 → CTE
│   └── T6-10: const enum ambient 声明 (declare) → CTE
│
├── T7: 混合类型 enum → 编译报错 — 7 用例
│   ├── T7-01: int 与 string 混合 → FAIL
│   ├── T7-02: string 与 int 混合 (反序) → FAIL
│   ├── T7-03: int 与 boolean 混合 → FAIL
│   ├── T7-04: string 与 boolean 混合 → FAIL
│   ├── T7-05: 多种类型混合 → FAIL
│   ├── T7-06: int 与 null 混合 → FAIL
│   └── T7-07: string 与 undefined 混合 → FAIL
│
├── T8: 边界与组合场景 — 14 用例
│   ├── T8-01: 显式注解 int (合法冗余) → PASS
│   ├── T8-02: 显式注解 string (合法冗余) → PASS
│   ├── T8-03: 注解 long + 值含 string → FAIL (类型不一致)
│   ├── T8-04: 注解 string + 值含 int → FAIL (类型不一致)
│   ├── T8-05: 注解 int + 值含 long 字面量 → FAIL (值域溢出)
│   ├── T8-06: 注解 int + 含负数 → PASS
│   ├── T8-07: 计算表达式 (1+2, 3*4) → PASS
│   ├── T8-08: 位运算 (1<<0, 1<<1) → PASS
│   ├── T8-09: 引用其他枚举成员 (A+1) → PASS
│   ├── T8-10: 位或组合 (READ|WRITE) → PASS
│   ├── T8-11: 枚举在 switch 中使用 → PASS
│   ├── T8-12: 枚举作为函数参数 → PASS
│   ├── T8-13: 枚举作为类字段类型 → PASS
│   └── T8-14: 枚举导出导入 → PASS
│
├── T9: 负向 / 错误恢复 / 诊断质量 — 7 用例
│   ├── T9-01: long 报错定位到具体成员 → 验证错误信息
│   ├── T9-02: double 报错信息明确 → 验证错误信息
│   ├── T9-03: const enum 报错信息明确 → 验证错误信息
│   ├── T9-04: 多个错误同时存在 → 验证分别报告
│   ├── T9-05: long + 混合类型双重违规 → 验证双重报错
│   ├── T9-06: 同文件多 enum 部分合法部分非法 → 验证隔离性
│   └── T9-07: 空的 const enum → CTE
│
├── 替代方案验证 (R) — 3 用例
│   ├── R-01: 普通 enum 替代 const enum → PASS
│   ├── R-02: 常量对象替代 const enum → PASS
│   └── R-03: 字面量联合类型替代 → PASS
│
├── 类型 x 推断方式 测试矩阵
│   │         │ 隐式推断 │ 注解int │ 注解string │ 注解long │ 注解double │
│   │  int    │  PASS    │  PASS   │   FAIL     │ FAIL域  │   FAIL     │
│   │  string │  PASS    │  FAIL   │   PASS     │  FAIL   │   FAIL     │
│   │  long   │  FAIL    │  FAIL域 │   FAIL     │  PASS   │   FAIL     │
│   │  double │  FAIL    │  FAIL   │   FAIL     │  FAIL   │   FAIL     │
│   │  float  │  FAIL    │  FAIL   │   FAIL     │  FAIL   │   FAIL     │
│   │  boolean│  FAIL    │  FAIL   │   FAIL     │  FAIL   │   FAIL     │
│   │  null   │  FAIL    │  FAIL   │   FAIL     │  FAIL   │   FAIL     │
│
└── 测试优先级
    ├── P0 (核心新增约束): T2 + T3 + T6 = 24 用例
    ├── P1 (合法路径回归): T1 + T4 = 13 用例
    ├── P2 (边界场景):     T5 + T7 = 10 用例
    └── P3 (组合/诊断):    T8 + T9 = 21 用例
```

---

## Mermaid 脑图（支持 Mermaid 渲染的工具可直接可视化）

```mermaid
mindmap
  root((ArkTS Enum\n测试设计\n54 用例))
    核心约束
      隐式推断白名单仅 int string
      long double 必须显式注解
      禁止 const enum CTE
      禁止浮点类型值
    T1_隐式推断合法_8例
      int 字面量
      int 自动递增
      string 字面量
      int 含负数
      int32 边界值
      空 enum
      单成员 int
      单成员 string
    T2_long隐式推断报错_7例
      long 字面量
      long 负值
      long 最大值
      long 最小值
      long 零值 0n
      int long 混合
      string long 混合
    T3_double_float报错_7例
      double 字面量
      float 字面量
      double 科学计数法
      double 零值
      int double 混合
      string double 混合
      double 整数值 1.0
    T4_显式注解long合法_5例
      显式 long 基础
      long 含负值
      long 自动递增
      long 最大值
      long 最小值
    T5_显式注解double_3例
      注解 double
      注解 float
      注解 number
      全部 FAIL 显式不豁免
    T6_const_enum禁用CTE_10例
      基础声明
      含 string
      无初始值
      含 long
      export 导出
      模块 import
      switch 中
      函数参数
      类字段
      ambient 声明
    T7_混合类型报错_7例
      int string 混合
      string int 反序
      int boolean 混合
      string boolean 混合
      多种类型混合
      int null 混合
      string undefined 混合
    T8_边界组合_14例
      显式注解 int 合法冗余
      显式注解 string 合法冗余
      注解类型与值不一致
      注解 int 值域溢出
      计算表达式
      位运算
      引用其他成员
      位或组合
      switch 函数参数 类字段 导入导出
    T9_错误恢复诊断_7例
      报错定位到具体成员
      double 报错信息明确
      const enum 报错信息
      多错误同时报告
      双重违规双重报错
      多 enum 隔离性
      空 const enum
    替代方案_3例
      普通 enum 替代
      常量对象替代
      字面量联合类型
    优先级
      P0_T2+T3+T6_24例
      P1_T1+T4_13例
      P2_T5+T7_10例
      P3_T8+T9_21例
```

---

## PlantUML 脑图（@startmindmap 格式）

```plantuml
@startmindmap
skinparam NodePadding 10
skinparam Margin 10

* ArkTS Enum 底层类型约束测试设计
** 54 用例
*** 核心约束
**** 隐式推断白名单仅 int / string
**** long / double 必须显式注解底层类型
**** 禁止 const enum (CTE)
**** 禁止浮点类型值
*** T1: 隐式推断合法 (8)
**** int 字面量 → PASS
**** int 自动递增 → PASS
**** string 字面量 → PASS
**** int 含负数 → PASS
**** int32 边界值 → PASS
**** 空 enum → PASS
**** 单成员 int → PASS
**** 单成员 string → PASS
*** T2: long 隐式推断报错 (7)
**** long 字面量 → FAIL
**** long 负值 → FAIL
**** long 最大值 → FAIL
**** long 最小值 → FAIL
**** long 零值 (0n) → FAIL
**** int + long 混合 → FAIL
**** string + long 混合 → FAIL
*** T3: double/float 报错 (7)
**** double 字面量 → FAIL
**** float 字面量 → FAIL
**** double 科学计数法 → FAIL
**** double 零值 (0.0) → FAIL
**** int + double 混合 → FAIL
**** string + double 混合 → FAIL
**** double 整数值 (1.0) → FAIL
*** T4: 显式注解 long 合法 (5)
**** 显式 long 基础 → PASS
**** long 含负值 → PASS
**** long 自动递增 → PASS
**** long 最大值 → PASS
**** long 最小值 → PASS
*** T5: 显式注解 double (3)
**** 注解 double → FAIL
**** 注解 float → FAIL
**** 注解 number → FAIL
**** (显式不豁免浮点禁用)
*** T6: const enum 禁用 (10)
**** 基础声明 → CTE
**** 含 string → CTE
**** 无初始值 → CTE
**** 含 long → CTE
**** export → CTE
**** 模块 import → CTE
**** switch 中 → CTE
**** 函数参数 → CTE
**** 类字段 → CTE
**** ambient → CTE
*** T7: 混合类型报错 (7)
**** int + string → FAIL
**** string + int → FAIL
**** int + boolean → FAIL
**** string + boolean → FAIL
**** 多种类型 → FAIL
**** int + null → FAIL
**** string + undefined → FAIL
*** T8: 边界与组合 (14)
**** 显式注解 int (冗余) → PASS
**** 显式注解 string (冗余) → PASS
**** 注解与值类型不一致 → FAIL
**** 注解 int 值域溢出 → FAIL
**** 计算表达式 → PASS
**** 位运算 → PASS
**** 引用其他成员 → PASS
**** 位或组合 → PASS
**** switch/函数/类字段/导入导出 → PASS
*** T9: 诊断质量 (7)
**** 报错定位具体成员
**** double 报错明确
**** const enum 报错明确
**** 多错误分别报告
**** 双重违规双重报错
**** 多 enum 隔离性
**** 空 const enum → CTE
*** 替代方案 (3)
**** 普通 enum → PASS
**** 常量对象 → PASS
**** 字面量联合类型 → PASS
@endmindmap
```

---

> 文件保存于桌面：`ArkTS_Enum_测试设计脑图.md`
>
> 可视化建议：
> - **Mermaid 脑图**：粘贴到 [mermaid.live](https://mermaid.live) 即可渲染
> - **PlantUML 脑图**：粘贴到 [plantuml.com](https://www.plantuml.com/plantuml) 的 PlantUML Server 即可渲染
> - **文本脑图**：直接在任意编辑器中查看缩进结构

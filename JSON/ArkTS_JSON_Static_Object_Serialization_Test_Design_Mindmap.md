# ArkTS JSON 静态对象序列化测试设计脑图

## Scope

- 主题：ArkTS 静态语言中 JSON 序列化静态对象测试设计
- 关注点：
  - 静态对象布局
  - 类实例与嵌套对象
  - 数组、枚举、可选字段、`null` / `undefined`
  - 方法、getter / setter、只读字段、静态字段
  - `JSON.stringify()` 与 `JSON.parse()` 联动验证

## Mindmap

```mermaid
mindmap
  root((ArkTS JSON静态对象序列化测试))
    基础对象序列化
      单字段对象
      多字段对象
      不同基础类型字段
        int
        long
        double
        boolean
        string
      空对象
    类实例序列化
      普通类实例
      构造函数初始化字段
      默认值字段
      继承类实例
      导出类实例
    字段可见性
      public字段
      private字段
      protected字段
      readonly字段
      static字段
    特殊成员处理
      方法成员是否参与序列化
      getter是否参与序列化
      setter不应直接序列化
      accessor与字段同名场景
    空值与可选值
      null字段
      undefined字段
      可选字段已赋值
      可选字段未赋值
      null与undefined混合
    嵌套对象
      对象包含对象
      多层嵌套对象
      对象包含类实例
      类实例包含对象字面量
    数组与集合
      基础类型数组
      对象数组
      嵌套数组
      空数组
      Map是否支持直接序列化
      Set是否支持直接序列化
    枚举相关
      整数枚举字段
      字符串枚举字段
      枚举数组
      枚举嵌套到对象
    类型边界
      bigint字段
      char字段
      tuple字段
      union字段
      interface类型对象
      Any/Object字段
    JSON结果校验
      输出字符串格式正确
      字段名正确
      字段顺序是否稳定
      数值格式是否符合预期
      字符串转义
      Unicode字符
    反序列化配合验证
      stringify后parse
      parse结果字段值一致
      parse后类型退化
      parse后类方法丢失
    异常与限制
      循环引用对象
      不可序列化成员
      超深嵌套
      非法JSON值来源
    静态语言特性专项
      固定对象布局
      动态新增属性不可用
      删除属性后场景
      显式类型字段一致性
      序列化前后静态语义差异
```

## Test Design Points

### 1. 基础对象序列化

- 单字段对象：验证单个 `int` / `string` 字段的 JSON 输出。
- 多字段对象：验证多个基础类型字段同时存在时的序列化结果。
- 空对象：验证无有效字段对象是否输出 `{}`。

### 2. 类实例序列化

- 普通类实例：显式声明字段并初始化后序列化。
- 构造函数初始化：验证构造参数最终进入 JSON。
- 默认值字段：验证未修改字段仍被序列化。
- 继承对象：验证父类字段与子类字段的表现。

### 3. 字段可见性

- `public` 字段是否正常进入 JSON。
- `private` / `protected` 字段是否出现在结果中。
- `readonly` 字段是否参与序列化。
- `static` 字段是否属于实例序列化结果。

### 4. 特殊成员处理

- 方法成员不应直接出现在 JSON 字符串中。
- getter 是否以结果值形式参与序列化。
- setter 本身不应出现在 JSON 结果中。
- 字段与访问器同名时的优先级行为。

### 5. 空值与可选值

- `null` 字段应验证是否保留为 `"key": null`。
- `undefined` 字段应验证是否被忽略。
- 可选字段已赋值与未赋值两种情况分别验证。
- `null` 与 `undefined` 混合场景需单独覆盖。

### 6. 嵌套对象

- 一层对象嵌套。
- 多层对象嵌套。
- 类实例嵌套类实例。
- 类实例中包含对象字面量字段。

### 7. 数组与集合

- 基础类型数组序列化。
- 对象数组序列化。
- 嵌套数组与空数组。
- `Map` / `Set` 直接 `JSON.stringify()` 的行为验证。

### 8. 枚举字段

- 整数枚举字段序列化结果。
- 字符串枚举字段序列化结果。
- 枚举数组与嵌套枚举对象。

### 9. 类型边界

- `bigint` 字段行为。
- `char` 字段行为。
- tuple 序列化表现。
- union / interface / `Object` 字段的运行时结果。

### 10. JSON 输出专项校验

- 字段名是否正确。
- 字段顺序是否稳定。
- 数值是否按预期格式输出。
- 特殊字符转义。
- Unicode 字符序列化。

### 11. stringify + parse 联动

- round-trip 后字段值一致。
- parse 后类型退化为普通对象。
- 类方法和访问器语义丢失。
- 嵌套结构在 parse 后仍保持值一致。

### 12. 异常与限制

- 循环引用对象。
- 不可序列化成员。
- 超深嵌套。
- 非法来源值组合。

## Recommended Priority

### P0

- 普通类实例序列化
- 多字段基础类型
- `null` / `undefined`
- 嵌套对象
- 对象数组
- 方法不参与序列化
- `stringify + parse` 基本一致性

### P1

- getter / setter
- 继承对象
- `readonly`
- 枚举字段
- tuple / interface / union

### P2

- `Map` / `Set`
- `bigint`
- 循环引用
- 超深嵌套
- Unicode / 转义细节

## Suggested Case IDs

- `JSON_OBJ_PASS_001_basic_class_fields`
- `JSON_OBJ_PASS_002_nested_object`
- `JSON_OBJ_PASS_003_object_array`
- `JSON_OBJ_PASS_004_null_field`
- `JSON_OBJ_PASS_005_undefined_field_behavior`
- `JSON_OBJ_PASS_006_enum_field`
- `JSON_OBJ_PASS_007_readonly_field`
- `JSON_OBJ_PASS_008_round_trip_parse`
- `JSON_OBJ_FAIL_001_circular_reference`
- `JSON_OBJ_LIMIT_001_bigint_serialization`
- `JSON_OBJ_LIMIT_002_map_serialization`
- `JSON_OBJ_LIMIT_003_set_serialization`


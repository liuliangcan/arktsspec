# 注解枚举默认值跨模块导入逆向分析

## 背景

问题场景来自开发修复 `10671.diff`：导出模块中定义枚举类型，并在导出的注解字段默认值中引用该枚举成员；使用模块只导入注解、不导入枚举时，旧实现会编译失败。

```ts
// export.ets
export declare enum Reu {
  def = 0
}

export @interface Res {
  mem: Reu = Reu.def
}

// main.ets
import { Res } from "./export"

@Res
class A {}
```

## 规范依据

- `spec/annotations.md`：注解字段类型允许使用枚举类型，也允许使用这些类型的数组。
- `spec/annotations.md`：注解字段默认值必须是可在编译期求值的常量表达式。
- `spec/annotations.md`：使用注解时，所有无默认值字段必须显式提供；带默认值字段可省略。
- `spec/annotations.md`：注解声明可以 `export` 并在其他模块 `import` 后使用；使用处要求注解名本身可访问。

## 逆向分析

该问题暴露的核心风险是：注解使用处省略字段时，编译器会把注解声明中的默认字段复制到使用点。如果复制后的默认值表达式在使用点上下文重新解析，则 `Reu.def` 需要使用模块也导入 `Reu`，这与注解默认值的声明上下文语义不一致。

`10671.diff` 的修复方向是将默认字段复制后的 `Check` 移到 annotation copy post lowering 阶段，使复制出的字段重新检查时具备正确上下文。测试应覆盖默认值表达式来自当前声明模块、声明模块私有导入、数组默认值，以及使用点显式引用未导入枚举仍应失败的边界。

## 新增用例

| 用例 | 预期 | 覆盖点 |
|---|---|---|
| `modules/ANNO_IMPORT_PASS_003_enum_default_only_import_annotation.ets` | 编译通过 | 使用处只导入注解，省略枚举字段，默认值引用导出模块内枚举 |
| `modules/ANNO_IMPORT_PASS_004_enum_explicit_import_annotation_and_enum.ets` | 编译通过 | 使用处显式传枚举值，并正确导入注解和枚举 |
| `modules/ANNO_IMPORT_PASS_005_enum_default_namespace_annotation.ets` | 编译通过 | 命名空间导入注解，省略枚举默认字段 |
| `modules/ANNO_IMPORT_PASS_006_enum_array_default_only_import_annotation.ets` | 编译通过 | 注解字段为枚举数组，数组默认值引用枚举成员，使用处只导入注解 |
| `modules/ANNO_IMPORT_PASS_007_private_imported_enum_default_only_import_annotation.ets` | 编译通过 | 注解声明模块私有导入枚举并作为默认值使用，使用处只导入注解 |
| `modules/ANNO_IMPORT_FAIL_004_enum_explicit_value_without_enum_import.ets` | 编译失败 | 使用处显式写 `AnnoEnumDefaultStatus.def` 但未导入枚举名，应按使用点作用域报未解析 |

## WSL 验证结果

验证目录：

```text
/home/xhl/arkcompiler/test/annotation_enum_default_review
```

编译器：

```text
/home/xhl/arkcompiler/runtime_core/static_core/out/bin/es2panda
```

新增用例单独验证结果：

```text
PASS pass rc=0 ANNO_IMPORT_PASS_003_enum_default_only_import_annotation.ets
PASS pass rc=0 ANNO_IMPORT_PASS_004_enum_explicit_import_annotation_and_enum.ets
PASS pass rc=0 ANNO_IMPORT_PASS_005_enum_default_namespace_annotation.ets
PASS pass rc=0 ANNO_IMPORT_PASS_006_enum_array_default_only_import_annotation.ets
PASS pass rc=0 ANNO_IMPORT_PASS_007_private_imported_enum_default_only_import_annotation.ets
PASS fail rc=1 ANNO_IMPORT_FAIL_004_enum_explicit_value_without_enum_import.ets
```

负向用例实际错误：

```text
[ANNO_IMPORT_FAIL_004_enum_explicit_value_without_enum_import.ets:4:24] Semantic error ESE0012: Invalid value for annotation field, expected a constant literal.
[ANNO_IMPORT_FAIL_004_enum_explicit_value_without_enum_import.ets:4:24] Semantic error ESE0143: Unresolved reference AnnoEnumDefaultStatus
```

结论：新增回归用例均符合预期，当前未在该问题扩展场景中发现新的实现问题。

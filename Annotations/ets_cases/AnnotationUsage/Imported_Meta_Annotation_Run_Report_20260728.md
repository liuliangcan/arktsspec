# 导入注解修饰注解声明验证报告

## 测试目标

验证导出的自定义注解在其他模块导入后，作为 meta-annotation 修饰新的
`@interface` 声明，并覆盖字段校验、重复使用和导出可见性。

## 验证环境

- 日期：2026-07-28
- 编译器：Es2panda 0.1
- Build date：2026-07-19_15:00:57
- Commit：`b891b51cb1e1924c24934bbb5772a163486afb6c`
- WSL 目录：`/home/xhl/arkcompiler/test/imported_meta_annotation_cases`
- 汇总：`imported_meta_annotation_summary.tsv`

## 验证结果

| 用例 | 规范预期 | 实际结果 | 判定 |
|---|---|---|---|
| `anno_meta_export.ets` | 编译成功 | 编译成功 | 符合 |
| `ANNO_IMPORT_PASS_008_named_import_meta_annotation.ets` | 编译成功 | `ESE0006` | 不符合 |
| `ANNO_IMPORT_PASS_009_namespace_import_meta_annotation.ets` | 编译成功 | 编译成功 | 符合 |
| `ANNO_IMPORT_PASS_010_marker_meta_annotation.ets` | 编译成功 | 编译成功 | 符合 |
| `ANNO_IMPORT_FAIL_005_meta_annotation_missing_required_field.ets` | 编译失败 | `ESE0044` | 符合 |
| `ANNO_IMPORT_FAIL_006_repeat_meta_annotation.ets` | 编译失败 | `ESE0041` | 符合 |
| `ANNO_IMPORT_FAIL_007_non_exported_meta_annotation.ets` | 编译失败 | `ESE0355`，并产生后续 `ESE0067` | 符合 |

总计 7 个编译目标，6 个符合预期，1 个不符合预期。

## 已发现问题

相同的导出自定义注解作为 meta-annotation 使用时，导入形式导致不同结果：

```ts
import { AnnoImportedMeta } from "./anno_meta_export"

@AnnoImportedMeta({name: "NamedMeta"})
@interface Target {}
```

当前错误：

```text
ESE0006: Only standard annotations are allowed to be applied on annotations.
```

而语义等价的 namespace import 可以编译成功：

```ts
import * as meta from "./anno_meta_export"

@meta.AnnoImportedMeta({name: "NamespaceMeta"})
@interface Target {}
```

规范同时允许注解的命名导入和 namespace 导入，并将修饰另一个注解声明的注解定义为
meta-annotation，没有规定上述两种导入形式具有不同使用能力。因此当前行为不一致，
疑似未限定注解名和限定注解名走了不同的 meta-annotation 合法性检查路径。

## 结论

跨模块 namespace 导入的自定义 meta-annotation、字段默认值、无字段 marker、缺少必填字段、
重复使用和未导出可见性均已获得看护。命名导入场景已标记 Known issue，待反馈开发。

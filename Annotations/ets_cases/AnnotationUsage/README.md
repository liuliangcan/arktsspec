# AnnotationUsage

该目录存放 ArkTS 静态规范 `Annotations` 章节相关测试用例。

## 目录结构

- `compile-pass`：单文件正向编译用例。
- `compile-fail`：单文件负向编译用例。
- `modules`：多文件导入导出注解用例。
- `ambient`：包含 `.d.ets` 的 ambient 注解用例。
- `runtime`：预留给反射/runtime retention 相关用例。

## 规范来源

`spec/annotations.md`

## 专项补充

- 导入注解修饰注解声明：`modules/ANNO_IMPORT_PASS_008` 至 `PASS_010`、
  `ANNO_IMPORT_FAIL_005` 至 `FAIL_007`。
- 验证报告：`Imported_Meta_Annotation_Run_Report_20260728.md`。

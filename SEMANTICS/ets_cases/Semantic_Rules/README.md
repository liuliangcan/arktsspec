# ArkTS SEMANTIC RULES ETS 用例目录

目录分层：先按 `test_design/` 中的章节目录分组，再按预期结果分桶。

```text
Semantic_Rules/
  15_01_semantic_essentials/
    compile-pass/
    compile-fail/
    compile-warn/
    runtime/
  ...
```

总计：288 个用例。

## 总体计数

| 结果类型 | 数量 |
|---|---:|
| $bucket | 134 |
| $bucket | 92 |
| $bucket | 3 |
| $bucket | 59 |

## 分章节计数

| 章节目录 | compile-pass | compile-fail | compile-warn | runtime | 合计 |
|---|---:|---:|---:|---:|---:|
| $section | 14 | 6 | 0 | 0 | 20 |
| $section | 23 | 16 | 0 | 0 | 39 |
| $section | 8 | 5 | 0 | 0 | 13 |
| $section | 11 | 8 | 0 | 0 | 19 |
| $section | 8 | 5 | 0 | 0 | 13 |
| $section | 10 | 8 | 0 | 4 | 22 |
| $section | 12 | 7 | 0 | 3 | 22 |
| $section | 15 | 9 | 0 | 3 | 27 |
| $section | 10 | 6 | 0 | 3 | 19 |
| $section | 9 | 4 | 0 | 3 | 16 |
| $section | 0 | 5 | 3 | 16 | 24 |
| $section | 8 | 5 | 0 | 4 | 17 |
| $section | 4 | 4 | 0 | 8 | 16 |
| $section | 2 | 4 | 0 | 15 | 21 |

说明：每个 `.ets` 文件头保留 `@id`、`@expect`、`@section`、`@design` 元数据。

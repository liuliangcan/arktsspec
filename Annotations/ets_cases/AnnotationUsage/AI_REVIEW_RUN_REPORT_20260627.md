# ArkTS 静态注解章节 AI Review 复测报告

## 验证环境

- Windows 源目录：`C:\Users\Administrator\Desktop\arkts-spec\Annotations\ets_cases\AnnotationUsage`
- WSL 验证目录：`/home/xhl/arkcompiler/test/annotation_review_current`
- 编译器：`/home/xhl/arkcompiler/runtime_core/static_core/out/bin/es2panda`
- 命令形式：`es2panda --extension=ets --output=<abc> <case>.ets`

## 普通用例复测结果

本轮普通用例包含 `compile-pass`、`compile-fail`、`modules` 和 `ambient` 中可单文件编译验证的 case，不包含 `known-issues`。

```text
TOTAL=46
PASS=46
FAIL=0
```

分类统计：

```text
compile-pass: 11 / 11
compile-fail: 26 / 26
modules: 7 / 7
ambient: 2 / 2
```

说明：

- `ambient/ANNO_AMBIENT_BOUNDARY_001_mismatch_use.ets` 按边界用例处理，单文件编译预期通过。
- ambient mismatch 是否在多文件 link 阶段报错，仍需后续使用 link/arklink 流程验证。

## Known Issue 验证结果

### ANNO_KNOWN_ISSUE_001_target_string_literals

用例路径：

```text
known-issues/ANNO_KNOWN_ISSUE_001_target_string_literals.ets
```

spec 示例支持：

```ts
@Target(["FUNCTION", "CLASS_METHOD"])
@interface SpecialCall {}
```

当前实际错误：

```text
[ANNO_KNOWN_ISSUE_001_target_string_literals.ets:4:10] Semantic error ESE0227: Array element at index 0 with type '"CLASS"' is not compatible with the target array element type 'AnnotationTargets'
[ANNO_KNOWN_ISSUE_001_target_string_literals.ets:4:19] Semantic error ESE0227: Array element at index 1 with type '"FUNCTION"' is not compatible with the target array element type 'AnnotationTargets'
```

结论：当前实现要求 `AnnotationTargets.CLASS` 形式，拒绝 spec 示例中的字符串形式。建议反馈为 spec/实现不一致，需规范澄清。

### ANNO_KNOWN_ISSUE_002_runtime_annotation_type_access

用例路径：

```text
known-issues/ANNO_KNOWN_ISSUE_002_runtime_annotation_type_access.ets
```

spec 描述：`BYTECODE` 或 `RUNTIME` retention 注解会隐式生成同名 abstract class，字段为 `readonly`，数组字段为 `readonly array`。

当前实际错误：

```text
[ANNO_KNOWN_ISSUE_002_runtime_annotation_type_access.ets:10:34] Semantic error ESE0159: Annotations cannot be used as a type.
```

结论：当前实现仍禁止将注解名作为类型使用，与 `Runtime Access to Annotations` 小节描述不一致。建议作为实现缺口或 spec 澄清项反馈。

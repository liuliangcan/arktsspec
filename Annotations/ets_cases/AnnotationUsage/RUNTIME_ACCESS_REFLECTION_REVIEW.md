# 18.6 Runtime Access to Annotations 反射接口检索结论

## 检索范围

本次检索目录：

```text
/home/xhl/arkcompiler/runtime_core/static_core/plugins/ets/stdlib
```

重点检索关键字：

```text
reflect / Reflect / reflection
annotation / Annotation
getAnnotation / getAnnotations
metadata / Class / Field / Method
```

## 标准库中已存在的反射能力

检索到的 ArkTS 标准库反射相关文件主要包括：

```text
std/core/Reflect.ets
std/core/Class.ets
std/core/ReflectField.ets
std/core/ReflectInstanceField.ets
std/core/ReflectMethod.ets
std/core/ReflectInstanceMethod.ets
std/core/ReflectStaticMethod.ets
std/core/ReflectConstructor.ets
std/core/ReflectInternals.ets
std/core/Value.ets
```

`std/core/Class.ets` 公开了类元数据能力，例如：

```ts
Class.from<T>()
Class.of(obj)
getInstanceMethods()
getStaticMethods()
getInstanceFields()
getStaticFields()
getConstructors()
```

`std/core/Reflect.ets` 公开了递归查询字段/方法等辅助接口，例如：

```ts
reflect.getInstanceFieldsRecursive(targetClass)
reflect.getInstanceFieldsRecursiveByName(targetClass, name)
reflect.getInstanceMethodsRecursiveByName(targetClass, name)
```

## 未检索到的公开接口

在标准库 ArkTS 源码中未找到以下形式的公开 API：

```text
Class.getAnnotation(...)
Class.getAnnotations(...)
reflect.getAnnotation(...)
reflect.getAnnotations(...)
reflect.getAnnotationByType(...)
```

也就是说，目前没有发现可用于完成 spec 示例中这一步的标准库接口：

```ts
let my: MyAnno = // call of reflection library to get instance of annotation for type A
```

底层 `libarkfile` 中确实存在 annotation 数据访问能力，例如：

```text
libarkfile/annotation_data_accessor.h
libarkfile/class_data_accessor-inl.h
```

但这些是底层 C++/字节码文件访问能力，不是 ArkTS 标准库公开给 `.ets` 用例调用的反射 API。

## 对 18.6 用例设计的影响

`spec/annotations.md` 的 18.6 描述包含三类规则：

1. `BYTECODE` 或 `RUNTIME` retention 注解会隐式声明同名 abstract class。
2. 隐式 class 字段为 `readonly`，数组字段为 `readonly array`。
3. 获取该隐式 class 实例的唯一方式是调用 reflection library；`new` 和 `extends` 都应编译时报错。

当前可落地验证：

```text
ANNO_FAIL_025_runtime_annotation_new_not_allowed.ets
ANNO_FAIL_026_runtime_annotation_extends_not_allowed.ets
```

当前无法完整落地为 runtime 正向验证：

```text
@Retention("RUNTIME")
@interface MyAnno {
  name: string
  attrs: number[]
}

@MyAnno({name: "someName", attrs: [1, 2]})
class A {}

let my: MyAnno = <reflection API call>
```

原因是未找到公开的 reflection API 来按 class 和 annotation type 取回注解实例。

## 当前实现观察

尝试将 `RUNTIME` 注解名作为类型使用：

```ts
@Retention("RUNTIME")
@interface RuntimeAnno {
  name: string
}

function use(a: RuntimeAnno): void {}
```

当前编译器实际报错：

```text
Semantic error ESE0159: Annotations cannot be used as a type.
```

这与 18.6 中“隐式声明同名 abstract class”的描述不一致，因此已归档为：

```text
known-issues/ANNO_KNOWN_ISSUE_002_runtime_annotation_type_access.ets
```

## 建议反馈问题

建议向开发或规范负责人确认：

1. 当前 ArkTS 标准库是否计划提供公开的注解反射 API。
2. 18.6 中的 `call of reflection library` 对应的准确 API 名称和签名是什么。
3. `RUNTIME/BYTECODE` 注解同名 abstract class 是否应允许在源码中作为类型使用。
4. 如果暂不支持，应将 18.6 标注为未实现或调整 spec 示例，避免测试人员按 spec 编写不可落地用例。

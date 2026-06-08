# ArkTS Overloading 用例验证报告

## 验证环境

- WSL 目录：`/home/xhl/arkcompiler/test/overloading_cases`
- 编译器：`/home/xhl/arkcompiler/runtime_core/static_core/out/bin/es2panda`
- 运行脚本：`/home/xhl/arkcompiler/test/run.sh`
- 编译参数：`--opt-level=2 --extension=ets`
- 本地验证路径：`/mnt/c/Users/Administrator/Desktop/arkts-spec/SEMANTICS/ets_cases/Overloading`

## 正向用例

`compile-pass` 目录当前共 29 个 `.ets/.d.ets` 文件。

本轮新增的“主流静态语言预期”对照用例：

- `OVERLOAD_PASS_026_declared_receiver_type_top_level.ets`：顶层语句中 `let b: Base = d` 后调用 `b.pick(int)`，按 receiver 声明类型 `Base` 形成 overload set，预期返回 `base-number`。WSL 编译运行通过。
- `OVERLOAD_PASS_027_declared_receiver_type_function_body.ets`：函数体中同样 `let base: Base = derived` 后调用 `base.pick(int)`，按主流静态语言预期应返回 `base-number`。WSL 编译通过但运行失败，实际返回 `derived-int`，已在用例和本报告中标记 `KNOWN_ISSUE`。

此前已验证通过的正向覆盖包括：

- 基本函数、方法、构造器重载。
- 显式 overload list 顺序、文本位置不影响 overload set 顺序。
- generic 与 non-generic 等价时按文本顺序选择。
- overload set warning，不可达分支输出 `W2323`。
- 接口继承顺序、接口 override 去重。
- 类实例方法当前类/父类/接口顺序、direct supertypes。
- receiver function、overload + override、`super/static` 调用分派。

## 负向用例

`compile-fail` 目录当前共 27 个 `.ets/.d.ets` 文件。

已覆盖：

- 无匹配函数/构造器签名。
- 非泛型隐式 overload-equivalent 重复签名。
- 返回类型不参与 overload-equivalence 和 overload resolution。
- `Array<T>`、function type、tuple、constructor 参数的 effective signature type 擦除等价。
- explicit overload 引用不存在实体、非函数实体、隐式重载名、未列出同名函数/方法、访问修饰符不匹配、static/非 static 修饰符不匹配。
- `main` 禁止重载：`ESE0373 Main overload is not enabled`。
- union common member 中成员为 overload 时访问报错。
- receiver explicit overload 不能使用 method-call 语法调用。
- receiver function 与 public 实例方法同名冲突：`ESE0081`。

## KNOWN_ISSUE

以下用例按设计预期应失败或通过，但当前 ArkTS 实际行为与预期不一致，已标记待反馈：

- `OVERLOAD_FAIL_026_static_method_not_inherited_for_overload.ets`：按规范 class static method overload set 只考虑当前类直接定义的 static 方法；当前编译器对 `OverloadFail026Derived.select(26)` 回退解析到父类 static 方法，编译通过。
- `OVERLOAD_PASS_027_declared_receiver_type_function_body.ets`：按主流静态语言预期，函数体内 `let base: Base = derived` 后 `base.pick(27)` 应按 `Base` overload set 选择 `pickNumber(number)` 并返回 `base-number`；当前 ArkTS 实际选择 `Derived` overload set 中的 `pickInt(int)`，返回 `derived-int`，运行断言失败。

## Java/Swift 对照

此前已将同类场景转为 Java 和 Swift 源码：

- Java 实际运行结果：顶层风格和函数体风格均输出 `derived-int`、`base-number`。
- Swift 源码已生成，但当前环境无 Swift 编译器，未实际运行；按 Swift 静态重载解析预期也应为 `derived-int`、`base-number`。

## 结论

按“不考虑 smart cast、采用主流静态语言 receiver 声明类型决定 overload set”的测试口径，顶层语句场景当前符合预期，函数体场景当前不符合预期。该差异已通过 `OVERLOAD_PASS_026_declared_receiver_type_top_level.ets` 与 `OVERLOAD_PASS_027_declared_receiver_type_function_body.ets` 成对用例固化。

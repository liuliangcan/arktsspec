# 子类同名同类型字段覆盖父类字段后，通过父类类型访问返回父类初始化值

## 问题结论

当前运行结果中，第一次 `get_field(a)` 返回 `5`，与 ArkTS 静态规范不一致。按规范，`D_F143.f` 是对 `C_F143.f` 的同名同类型字段覆盖，子类字段声明不会新增独立字段，只会改变该字段的初始化。因此通过 `C_F143` 类型形参访问 `a.f` 时，也应返回覆盖后的字段值 `"abc"`。

## 最小复现代码

```ets
class C_F143 {
  f: Object = 5
}

interface I_F143 {
  f: Object
}

class D_F143 extends C_F143 implements I_F143 {
  f: Object = "abc"
}

function get_prop(i: I_F143): Object {
  return i.f
}

function set_prop(i: I_F143, value: Object) {
  i.f = value
}

function get_field(a: C_F143): Object {
  return a.f
}

function set_field(a: C_F143, value: Object) {
  a.f = value
}

let a: D_F143 = new D_F143()
console.log(a.f)
console.log(get_prop(a))
console.log(get_field(a))
```

## 实际结果

```text
a.f          -> "abc"
get_prop(a)  -> "abc"
get_field(a) -> 5
```

其中第一次 `get_field(a)` 实际返回父类字段初始化值 `5`。

## 预期结果

```text
a.f          -> "abc"
get_prop(a)  -> "abc"
get_field(a) -> "abc"
```

后续字段写入也应作用在同一个被覆盖字段上：

```ets
set_field(a, 7)
// a.f, get_prop(a), get_field(a) 均应返回 7

set_prop(a, "abc")
// a.f, get_prop(a), get_field(a) 均应返回 "abc"
```

## 规范依据

ArkTS 静态规范 `spec/classes.md` 的 `Override Fields` 章节说明：

- 子类扩展父类时，父类实例字段可以被子类同名、同类型字段覆盖。
- 新声明不会向 class type 新增字段，只允许改变字段初始化。
- `override` 关键字不是必需的。

本例中：

```ets
class C_F143 {
  f: Object = 5
}

class D_F143 extends C_F143 implements I_F143 {
  f: Object = "abc"
}
```

`D_F143.f` 与 `C_F143.f` 同名且同为 `Object` 类型，因此应为字段覆盖关系，而不是父类字段和子类字段各自独立存在。

同时，接口属性由字段实现时，规范说明：

- class field 实现接口 property 时，该字段表示为实例数据成员；
- 通过接口类型引用访问 property 时，编译器隐式生成 getter/setter；
- 这些 getter/setter 应访问实现该接口属性的普通 class field。

因此 `get_prop(a)` 和 `get_field(a)` 都应访问同一个被 `D_F143` 覆盖后的字段。

## 问题分析

当前实际行为表现为：

- `a.f` 和 `get_prop(a)` 访问到了子类字段初始化值 `"abc"`；
- `get_field(a)` 通过父类类型 `C_F143` 访问时返回了父类字段初始化值 `5`；
- 这说明运行时或编译期字段访问路径可能把父类字段与子类覆盖字段错误地当成两个独立存储槽处理。

该行为违反了规范中“overriding field adds no new field to the class type”的要求。

## 建议定位方向

请开发重点确认以下逻辑：

1. 子类同名同类型实例字段覆盖父类字段时，是否错误生成了新的实例字段槽位。
2. 通过父类静态类型访问字段时，是否错误绑定到父类字段槽位，而不是覆盖后的字段。
3. 接口属性隐式 getter/setter 与 class field 访问是否使用了不同字段解析路径。

## 建议问题标题

`[ArkTS Static] 子类覆盖父类同名同类型字段后，通过父类类型访问仍返回父类初始化值`

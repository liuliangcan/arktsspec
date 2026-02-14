# ArkTS Scope（4.3）测试设计脑图

> 基于 ArkTS Specification 4.3 Scopes
> 目标：系统覆盖 **名字声明、可见性、限定访问、遮蔽、非法访问** 等所有作用域规则

---

## 一、测试总目标（Root）

* 验证 ArkTS **严格词法作用域（Lexical Scope）**
* 验证 **哪些实体必须使用限定名（qualified name）**
* 验证不同作用域层级的 **可见性边界**
* 防止 TS / JS 风格作用域回退

---

## 二、必须使用限定名的实体（强规则）

### 2.1 Class / Interface 成员

* static 成员 → `ClassName.member`
* instance 成员 → `this.member` / `obj.member`

**测试点**

* ❌ 直接使用简单名访问成员
* ✅ 通过 `this / obj / ClassName` 访问

---

### 2.2 Namespace 内声明的实体

* 访问必须使用 `NamespaceName.X`

**测试点**

* ❌ 不带 namespace 前缀访问
* ✅ `NS.X`

---

### 2.3 Qualified Import 导入的实体

* 只能通过导入名限定访问

---

## 三、Module Level Scope（模块作用域）

### 3.1 顶层声明规则

* class / interface / enum / function：全模块可见
* let / const：从声明点开始可见

**测试点**

* ❌ 变量前向引用
* ✅ 类型前向引用

---

### 3.2 export / import 行为

* export 后可跨模块访问
* 非 export 仅模块内可见

---

## 四、Namespace Level Scope（命名空间作用域）

### 4.1 namespace 内声明

* 常量 / 变量：从声明点开始
* 其他实体：整个 namespace 可见

---

### 4.2 namespace 导出规则

* export 后必须 `NS.X` 访问
* 嵌套 namespace：`A.B.C`

---

## 五、Class Level Scope（类作用域）

### 5.1 成员访问规则

* 成员不可使用简单名
* static / instance 可同名

**测试点**

* ❌ 成员简单名访问
* ✅ `this.x / obj.x / Class.x`

---

### 5.2 访问控制（结合 Access Modifier）

* public / protected / private
* 派生类可见性

---

## 六、Interface Level Scope（接口作用域）

* 成员默认 public
* 通过接口类型访问

**测试点**

* 接口成员可见性
* 实现类访问合法性

---

## 七、Type Parameter Scope（类型参数作用域）

### 7.1 Class / Interface 泛型参数

* 作用域：整个声明
* ❌ static 成员不可使用

---

### 7.2 Function 泛型参数

* 覆盖函数签名 + 函数体

---

## 八、Function / Method Scope（函数 / 方法作用域）

### 8.1 参数与局部变量

* 从声明点开始可见

**测试点**

* ❌ 使用尚未声明的变量

---

### 8.2 局部类型声明

* class / interface / enum
* 仅函数体内可见

---

## 九、Block Scope（块级作用域）

* if / for / while / switch / try
* 生命周期最短

**测试点**

* ❌ block 外访问

---

## 十、作用域重叠与遮蔽（Shadowing）

### 10.1 内层遮蔽外层

* 内层声明优先
* 外层完全不可访问

---

### 10.2 非法重声明

* 同一作用域重复声明

---

## 十一、成员访问统一规则（总结节点）

* class / interface / enum 成员
* 只能通过 `.` 运算符访问

---

## 十二、测试实现映射（XTS）

### 编译期正例（compile-pass）

* 合法访问
* 合法限定名

### 编译期反例（compile-fail）

* 非法简单名访问
* 非法作用域访问
* 遮蔽冲突

---

## 十三、规范级结论（Leaf）

> ArkTS Scope 规则是**强静态、强限定、不可回溯**的：
>
> * 名字解析完全由词法作用域决定
> * 必须限定的实体永远不能使用简单名
> * 内层作用域一旦声明即完全遮蔽外层

# ArkTS 静态语言错误处理测试设计脑图

```text
Error Handling 测试设计
├─ 1. 章节目标与范围
│  ├─ 目标
│  │  ├─ 验证语言对错误场景的响应与恢复支持
│  │  ├─ 验证正常执行会被错误中断
│  │  └─ 验证错误处理机制与规范描述一致
│  ├─ 范围来源
│  │  └─ 12_errors.rst: Error Handling / Errors
│  └─ 不在本章直接展开
│     ├─ Throw Statements 细节
│     ├─ Try Statements 细节
│     └─ Standard Library 全量错误类型
├─ 2. 错误总类定义
│  ├─ 规范术语
│  │  └─ error = 所有错误情形的统称
│  ├─ 一级分类
│  │  ├─ 运行时错误 Runtime errors
│  │  │  ├─ 空指针解引用
│  │  │  ├─ 数组越界检查失败
│  │  │  └─ 除零
│  │  └─ 操作完成失败 Operation completion failures
│  │     ├─ 文件不存在
│  │     ├─ 无读取权限
│  │     └─ 数据读取/处理失败
│  └─ 测试关注点
│     ├─ 两类错误均应纳入错误语义范围
│     ├─ 错误发生后正常流程被打断
│     └─ 不同错误来源均可被统一处理
├─ 3. 错误类型体系
│  ├─ 基类规则
│  │  └─ Error 是所有错误情形的基类
│  ├─ 标准库错误
│  │  ├─ 常见错误类已由标准库提供
│  │  └─ 示例: RangeError
│  ├─ 自定义错误
│  │  ├─ 可直接使用 Error
│  │  └─ 可继承 Error 创建子类
│  └─ 测试点
│     ├─ 能识别 Error 基类
│     ├─ 能识别标准库错误类型
│     ├─ 自定义错误子类可正常构造
│     └─ 自定义错误可包装原始错误
├─ 4. 错误来源
│  ├─ 运行时系统抛出
│  ├─ 标准库代码抛出
│  ├─ 开发者使用 throw 主动创建并抛出
│  └─ 测试点
│     ├─ 运行时错误可观测
│     ├─ 标准库错误可观测
│     ├─ throw 抛出的错误可被捕获
│     └─ 不同来源的错误在 try/catch 中行为一致
├─ 5. 错误处理机制
│  ├─ 抛出
│  │  └─ 通过 throw statements 创建/抛出新错误情形
│  ├─ 捕获
│  │  └─ 通过 try statements 处理错误
│  ├─ catch 参数
│  │  └─ 示例中 catch(x) 的 x 类型为 Error
│  └─ 测试点
│     ├─ try 内正常路径可返回结果
│     ├─ try 内错误路径进入 catch
│     ├─ catch 变量可按 Error 使用
│     └─ catch 后可执行补救逻辑
├─ 6. 类型判定与分支处理
│  ├─ instanceof 判定
│  │  └─ 示例: error instanceof RangeError
│  ├─ 已知错误分支
│  │  └─ 对可识别错误执行定向恢复
│  ├─ 未知错误分支
│  │  └─ 重新包装并抛出 UnknownError
│  └─ 测试点
│     ├─ RangeError 能被正确识别
│     ├─ 已知错误进入恢复分支
│     ├─ 未知错误进入重新抛出分支
│     └─ 包装后原始错误对象被保留
├─ 7. 恢复与不可恢复
│  ├─ 可恢复
│  │  ├─ 捕获后返回降级值
│  │  └─ 捕获后执行 handling_actions
│  ├─ 不可恢复
│  │  └─ 规范说明: Some errors cannot be recovered
│  └─ 测试点
│     ├─ 可恢复场景下流程继续运行
│     ├─ 降级返回值符合预期
│     ├─ 处理动作被调用
│     └─ 不可恢复错误不应被错误宣称为可恢复
├─ 8. 规范样例映射测试
│  ├─ 样例 A: get_array_element<T>
│  │  ├─ 输入合法索引
│  │  │  └─ 返回 array[index]
│  │  ├─ 输入负索引
│  │  │  └─ 触发 RangeError 并返回 undefined
│  │  ├─ 输入超上界索引
│  │  │  └─ 触发 RangeError 并返回 undefined
│  │  └─ 非 RangeError
│  │     └─ 抛出 UnknownError
│  ├─ 样例 B: UnknownError
│  │  ├─ 继承 Error 成立
│  │  ├─ super() 被调用
│  │  └─ error 字段保存原始错误
│  └─ 样例 C: handleAll
│     ├─ actions 正常执行
│     │  └─ handling_actions 不触发
│     ├─ actions 抛错
│     │  └─ handling_actions 触发
│     └─ catch 形参类型视为 Error
├─ 9. 测试设计维度
│  ├─ 功能维度
│  │  ├─ 抛出
│  │  ├─ 捕获
│  │  ├─ 分类
│  │  ├─ 识别
│  │  └─ 恢复
│  ├─ 边界维度
│  │  ├─ index < 0
│  │  ├─ index == 0
│  │  ├─ index == length - 1
│  │  └─ index >= length
│  ├─ 类型维度
│  │  ├─ Error
│  │  ├─ RangeError
│  │  └─ 用户自定义子类
│  ├─ 流程维度
│  │  ├─ 正常完成
│  │  ├─ 异常中断
│  │  ├─ 捕获恢复
│  │  └─ 重新抛出
│  └─ 结果维度
│     ├─ 返回正常值
│     ├─ 返回降级值 undefined
│     ├─ 执行处理动作
│     └─ 传播包装后的错误
├─ 10. 建议测试用例分组
│  ├─ EH-BASE
│  │  ├─ Error 作为基类验证
│  │  └─ 自定义错误继承链验证
│  ├─ EH-RUNTIME
│  │  ├─ 数组负索引
│  │  ├─ 数组上界越界
│  │  └─ 其他运行时错误代表场景
│  ├─ EH-OPFAIL
│  │  ├─ 文件不存在
│  │  └─ 权限不足
│  ├─ EH-CATCH
│  │  ├─ catch 捕获 Error
│  │  ├─ instanceof 分支
│  │  └─ handling_actions 执行
│  ├─ EH-RECOVER
│  │  ├─ 返回 undefined 降级
│  │  └─ 处理后继续执行
│  └─ EH-RETHROW
│     ├─ 未知错误重新包装
│     └─ UnknownError 保留原始错误
└─ 11. 通过准则
   ├─ 错误分类与规范一致
   ├─ Error 基类及子类行为正确
   ├─ throw/try/catch 协作符合预期
   ├─ 已知错误可恢复，未知错误可传播
   └─ 示例代码行为与规范描述一致
```

## 说明

- 本脑图严格基于 `12_errors.rst` 当前章节内容整理。
- 由于原章节仅概述错误处理模型，`throw statements`、`try statements` 的语法细节需结合对应章节继续细化测试。
- 如需，我可以继续把这份脑图扩展成测试点清单、测试用例表或 XMind/Markdown Outline 两种格式。

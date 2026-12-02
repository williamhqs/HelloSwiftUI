# HelloSwiftUI

SwiftUI 学习项目。通过实际代码现象验证核心机制，而非仅阅读文档。

## 目录

- 01. [Combine VS Observation](#01-combine-vs-observation)
- 02. [@State 与状态管理机制](#02-state-与状态管理机制)
- 03. [视图修饰符语法与组合机制](#03-视图修饰符语法与组合机制)
- 04. [跨平台布局：Size Class](#04-跨平台布局size-class)
- 05. [iPad 分屏与 Adaptive Layout](#05-ipad-分屏与-adaptive-layout)
- 06. [Sendable 与并发安全](#06-sendable-与并发安全)
- 07. [Clean Architecture 分层实践](#07-clean-architecture-分层实践)
- 08. [视图层逻辑抽取](#08-视图层逻辑抽取)
- 09. [单元测试组织（Feature-first）](#09-单元测试组织feature-first)

## 章节详情

### 01. Combine VS Observation

响应式数据流框架选型对比。验证两者在 View 刷新时机、内存语义、跨层传递上的实际差异。

### 02. @State 与状态管理机制

通过实际代码现象理解 `@State`、`@Binding`、`@Observable` 的存储位置与更新链路。

### 03. 视图修饰符语法与组合机制

验证修饰符的求值顺序、视图树展开方式（Modifier 链）与常见误用。

### 04. 跨平台布局：Size Class

理解 `horizontalSizeClass` / `verticalSizeClass`，区分 Compact 与 Regular 分支下的布局行为。

### 05. iPad 分屏与 Adaptive Layout

验证 Slide Over、Split View 下的布局自适应，掌握 `NavigationSplitView` 与条件分支的写法。

### 06. Sendable 与并发安全

通过实际项目场景理解 `Sendable` 规则：何时必须标记、何时不该硬约束、如何避免跨层泄漏。

### 07. Clean Architecture 分层实践

Core / Feature / View 分层组织，关注点分离与依赖方向约束。

### 08. 视图层逻辑抽取

格式化、日期转换等纯逻辑移出 View，抽取为独立可测试的类型。

### 09. 单元测试组织（Feature-first）

测试目录镜像生产代码结构，按业务模块分层放置，点到为止。

## 运行方式

```text
open HelloSwiftUI/HelloSwiftUI.xcodeproj
```

选择目标模拟器运行即可。每个章节对应一个独立的演示界面。

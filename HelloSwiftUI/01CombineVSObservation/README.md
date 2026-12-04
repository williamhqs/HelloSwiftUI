# 01. Combine vs Observation

## 核心问题

> 同一个属性变化，为什么 Combine 会多刷新界面，Observation 不会？

## 实验设计

两个 ViewModel，两个属性：`username`（页面显示）、`age`（页面不显示）。

```swift
// Combine 版本
final class CombineViewModel: ObservableObject {
    @Published var username: String = "Jim"
    @Published var age: Int = 18
}

// Observation 版本
@Observable
final class ObservationViewModel {
    var username: String = "Jim"
    var age: Int = 18
}
```

页面上只显示 `username`，按钮只改 `age`。**按道理 body 不该重跑**——因为 body 根本没读 age。

## 实验现象

| | Combine 版本 | Observation 版本 |
|---|---|---|
| 点按钮改 age | 背景色随机跳了（body 重跑） | 背景色纹丝不动 |
| `_printChanges()` 输出 | `@ObservableObject changed` | 什么都不打印 |

## 为什么 Combine 多刷新

### 证据 1：协议结构

`ObservableObject` 协议要求每个对象只有**一个** `objectWillChange`：

```swift
protocol ObservableObject {
    var objectWillChange: ObservableObjectPublisher { get }
}
```

不是每个属性一个，是一个对象共用一个。

### 证据 2：信号类型是 Void

```swift
public typealias ObservableObjectPublisher = PassthroughSubject<Void, Never>
```

泛型参数是 `Void`——**类型层面就不允许携带属性名**。`send()` 括号里是空的，发信号的人只能喊一声"我变了"，收信号的人不知道是什么变了。

### 证据 3：SwiftUI 只能兜底

SwiftUI 收到 `objectWillChange` 后手里没有细节，只能**把 body 整个重跑一遍**，跑完才知道哪里真的变了。哪怕 body 里根本没读 age，age 一变 body 还是要重跑。

**一句话：不是 Combine 想多刷，是信号粒度就这么粗，它没得选。**

## 为什么 Observation 少刷新

### 证据 1：控制台日志精确到属性名

Observation 版本（body 读过 age 时）打印：

```
ObservationView: @Observable viewModel.age changed.
```

对比 Combine 打印的 `object changed`——SwiftUI 清清楚楚知道是哪个属性变了。

### 证据 2：核心 API `withObservationTracking`

```swift
withObservationTracking {
    _ = v.username        // 只读了 username
} onChange: {
    print("有属性变了！")
}
```

- 在闭包里读了哪个属性，就**只**登记哪个
- 之后改 age → 不触发 onChange
- 之后改 username → 触发 onChange

SwiftUI 的 body 重跑机制就套在这个函数上。

### 证据 3：宏给每个属性装独立追踪器

`@Observable` 宏展开后，每个存储属性都有自己独立的"订阅列表"：

- age 变了 → 只查 age 的那张表
- username 变了 → 只查 username 的那张表

两张表互不相干。对比 Combine：整个 class 只有一张表（objectWillChange 的订阅列表）。

## 对比总结

| | Combine | Observation |
|---|---|---|
| 机制 | 协议，一个对象一个信号槽 | 宏，每个属性一个追踪钩子 |
| 信号携带 | Void（空） | 具体属性（key path） |
| 控制台打印 | `object changed` | `viewModel.age changed` |
| 信号粒度 | 对象级 | 属性级 |
| body 没读到的属性变了 | 也重跑 | 不重跑 |

## 比喻（视频脚本用）

> Combine 是大喇叭广播——一喊所有人都得到场。
> Observation 是花名册点名——只有订阅过的人才起身。

## 关键概念备忘

- **objectWillChange**：Combine 的对象级发布者，willSet 时机发出"即将变化"的 Void 信号
- **willSet 时机的意义**：批量合并多次属性变化，保证 body 求值时数据处于一致状态，支持动画插值
- **`@Observable`**：不是协议，是宏；在编译期给每个属性插入 get/set 追踪钩子
- **`withObservationTracking`**：Observation 框架的核心 API，SwiftUI body 刷新的底层机制

## 如何手动验证

1. 在 body 第一行加 `let _ = Self._printChanges()`
2. Combine 版本：改 age → 控制台打印 `@ObservableObject changed`
3. Observation 版本：改 age → 控制台无输出（body 没读 age）
4. Observation 版本：把 age 显示出来再改 → 控制台打印 `viewModel.age changed`

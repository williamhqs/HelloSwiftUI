# 02. MVI 架构

> Model-View-Intent：单向数据流，所有状态变化都必须经过 Intent 通道。

## 架构图

![MVI 单向数据流](mvi-flow.svg)

## 五个角色

| 角色 | 职责 | 对应代码 |
|---|---|---|
| View | 渲染 State，发用户动作 | [ArticleListView.swift](ArticleListView.swift) |
| Intent | 枚举所有意图（用户动作 + 网络回调） | [ArticleIntent.swift](ArticleIntent.swift) |
| Store + Reducer | 纯函数：`Intent + State → State` | [ArticleStore.swift](ArticleStore.swift) |
| State | 单一数据源，struct 只读 | [ArticleState](ArticleIntent.swift) |
| Service | 网络请求（副作用） | （待抽取） |

## 核心规则

1. **所有 state 变化必须走 Intent 通道**——网络回来后 `dispatch(.loadSuccess)`，不能直接改 state
2. **Reducer 是纯函数**——给定 state + intent，输出新 state，没有副作用
3. **State 是单一数据源**——View 只读，不写

## 当前实现的差距

- [ ] Intent 只有用户动作，缺 `loadSuccess` / `loadFailed`
- [ ] `reduce` 是状态修改语法糖，不是纯函数
- [ ] 网络请求写死在 Store 里，没抽 Service

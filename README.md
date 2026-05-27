# 扒手道具 — Thief Item Datapack

一个 Minecraft 1.21.1 数据包，让玩家可以消耗扒手道具来偷取附近玩家的随机物品。

## 特性

- 右键消耗扒手道具触发偷取
- 从最近玩家（10格内）背包中随机选取一件物品
- 被偷物品将在5分钟后自动归还原主（离线也会等上线归还）
- 纯原版实现，无需任何外部依赖

## 安装

1. 将 `thief-item` 文件夹放入 `datapacks/` 目录
2. 在游戏内执行 `/reload` 或 `/datapack enable "file/thief-item"`
3. 运行 `/function thief:setup` 初始化记分板（首次自动执行）

## 使用

### 获取扒手道具
```
/function thief:give_item
```

### 修改归还延迟（默认 6000 ticks = 5分钟）
```
/scoreboard players set #return_delay thief.config <ticks>
```
例如 10秒 = 200 ticks：
```
/scoreboard players set #return_delay thief.config 200
```

## 扒手道具属性

- 物品类型：木棍
- 右键长按消耗（吃食物动画）
- 一次性使用（消耗后消失）
- 偷取范围：10格
- 默认归还时间：5分钟

## 工作原理

1. 玩家消耗扒手道具 → 触发进度 → 执行 `thief:trigger`
2. 查找10格内最近的玩家作为目标
3. 随机选取目标背包槽位（0~35，快捷栏+主背包）
4. 将物品复制给扒手，清空目标槽位
5. 标记目标玩家，设置归还计时器
6. 每 tick 检查归还时间，到期后归还物品

## 文件结构

```
thief-item/
├── pack.mcmeta
└── data/
    ├── minecraft/tags/functions/load.json
    └── thief/
        ├── advancements/triggers/consume.json
        ├── functions/
        │   ├── trigger.mcfunction      # 入口：撤销进度，找目标
        │   ├── find_target.mcfunction  # 查找最近玩家
        │   ├── steal_init.mcfunction   # 初始化偷取流程
        │   ├── random_try.mcfunction   # 随机尝试槽位（最多30次）
        │   ├── check_slot.mcfunction   # 宏：检查指定槽位
        │   ├── do_steal.mcfunction     # 宏：执行偷取
        │   ├── setup.mcfunction        # 初始化记分板
        │   ├── give_item.mcfunction    # 给物品
        │   ├── tick.mcfunction         # 每tick检查归还
        │   ├── check_return.mcfunction # 比较归还时间
        │   ├── do_return.mcfunction    # 触发归还
        │   └── give_back.mcfunction    # 实际归还物品
        └── tags/functions/tick.json
```

## 配置

- `#return_delay thief.config` — 归还延迟（ticks），默认 6000
- `#attempts thief.data` — 随机尝试次数上限，默认 30
- 偷取范围：`distance=0.1..10` 可在 `find_target.mcfunction` 中修改

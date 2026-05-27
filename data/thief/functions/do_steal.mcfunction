# thief:do_steal — 执行偷取操作（宏函数）
# @s = 扒手
# storage thief:temp {slot:<int>}  来源槽位
# 目标标记: thief.target

# 将目标槽位物品复制到存储（备份，用于归还）
$data modify storage thief:storage stolen_item set from entity @p[tag=thief.target] Inventory[{Slot:$(slot)b}]

# 将物品复制给扒手
$item copy entity @p[tag=thief.target] container.$(slot) entity @s inventory.*

# 清空目标的对应槽位
$item replace entity @p[tag=thief.target] container.$(slot) with air

# 标记受害者为待归还（持久标签，离线上线后保留）
tag @p[tag=thief.target] add thief.victim

# 计算归还时间 = 当前游戏时间 + 延迟
execute store result score #now thief.data run time query gametime
scoreboard players operation #now thief.data += #return_delay thief.config
execute store result storage thief:storage stolen_return_at int 1 run scoreboard players get #now thief.data

# 提示扒手
tellraw @s [{"text":"偷到了！","color":"green"},{"text":" 物品将在 ","color":"gray"},{"text":"5分钟后","color":"gold"},{"text":" 归还原主","color":"gray"}]

# 提示目标
tellraw @p[tag=thief.target] [{"text":"你身上的一个物品被偷走了！","color":"red"},{"text":" 将在5分钟后归还","color":"gray"}]

# 清理标记
tag @a remove thief.target

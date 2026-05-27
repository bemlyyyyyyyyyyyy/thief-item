# thief:find_target — 查找最近的非扒手玩家
# @s = 扒手

# 标记扒手
tag @s add thief.thief

# 尝试查找10格内最近的非扒手玩家
execute as @p[distance=0.1..10,tag=!thief.thief,sort=nearest,limit=1] run function thief:steal_init

# 如果没找到目标则提示
execute unless entity @p[distance=0.1..10,tag=!thief.thief,sort=nearest,limit=1] run tellraw @s [{"text":"附近没有可偷的玩家！","color":"red"}]

# 清理标记
tag @s remove thief.thief

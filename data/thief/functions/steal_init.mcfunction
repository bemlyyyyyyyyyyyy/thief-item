# thief:steal_init — 开始随机搜索目标背包
# @s = 目标玩家，执行者即目标

# 标记目标
tag @s add thief.target

# 初始化尝试次数（最多30次随机尝试）
scoreboard players set #attempts thief.data 30

# 记录扒手UUID（供归还时使用）
execute as @a[tag=thief.thief,distance=0.1..10,sort=nearest,limit=1] run function thief:random_try

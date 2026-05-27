# thief:random_try — 随机尝试一个背包槽位
# @s = 扒手

# 减少剩余尝试次数
scoreboard players remove #attempts thief.data 1

# 尝试次数用完 → 目标没东西可偷
execute if score #attempts thief.data matches ..0 run tellraw @s [{"text":"目标的背包空空如也！","color":"red"}]
execute if score #attempts thief.data matches ..0 run tag @a remove thief.target
execute if score #attempts thief.data matches ..0 run return fail

# 随机选取槽位 0~35（快捷栏+主背包共36格）
execute store result storage thief:temp slot int 1 run random value 0..35

# 用宏检查该槽位
function thief:check_slot with storage thief:temp

# thief:check_slot — 宏函数：检查目标背包的指定槽位
# 调用时需 with storage {slot:<int>}
# @s = 扒手
# 目标标记: thief.target

# 尝试检查该槽位是否有物品
$execute if data entity @p[tag=thief.target] Inventory[{Slot:$(slot)b}] run return run function thief:do_steal

# 槽位为空 → 继续随机尝试
function thief:random_try

# thief:give_back — 把物品还给受害者
# 受害者标记: thief.victim

# 清除存储物品中的 Slot 值，避免槽位冲突
data remove storage thief:storage stolen_item.Slot

# 将物品追加到受害者背包（自动分配槽位）
data modify entity @a[tag=thief.victim,limit=1] Inventory append from storage thief:storage stolen_item

# 提示受害者
tellraw @a[tag=thief.victim,limit=1] [{"text":"之前被偷走的物品已归还！","color":"green"}]

# 清理所有归还相关数据
data remove storage thief:storage stolen_item
data remove storage thief:storage stolen_victim
data remove storage thief:storage stolen_return_at
tag @a remove thief.victim

# thief:give_item — 给执行者一个扒手道具（一次性消耗品）
# 用法: /function thief:give_item
# 或: /execute as <player> run function thief:give_item

give @s stick[minecraft:custom_data={thief_item:1b},minecraft:consumable={consume_seconds:1.6,animation:"eat"},minecraft:item_name='{"text":"扒手道具","color":"gold","italic":false}',minecraft:lore=['{"text":"右键偷取附近玩家的随机物品","color":"gray","italic":false}','{"text":"物品5分钟后归还原主","color":"dark_gray","italic":false}']]

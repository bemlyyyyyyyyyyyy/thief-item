# thief:do_return — 归还物品给受害者

# 检查受害者是否在线
execute if entity @a[tag=thief.victim,limit=1] run function thief:give_back

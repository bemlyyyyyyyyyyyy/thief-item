# thief:trigger — 消耗扒手道具时触发
# @s = 使用者（扒手）

# 撤销进度以允许重复触发
advancement revoke @s only thief:triggers/consume

# 查找最近目标并尝试偷取
function thief:find_target

# thief:tick — 每tick检查是否有待归还的物品

# 如果有待归还物品，检查时间
execute if data storage thief:storage stolen_item run function thief:check_return

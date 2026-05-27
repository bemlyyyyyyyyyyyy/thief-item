# thief:check_return — 检查是否到了归还时间

# 获取当前时间和归还时间
execute store result score #now thief.data run time query gametime
execute store result score #ret thief.data run data get storage thief:storage stolen_return_at

# 时间到了才执行归还
execute if score #now thief.data >= #ret thief.data run function thief:do_return

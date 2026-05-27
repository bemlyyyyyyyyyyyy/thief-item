# thief:setup — 首次加载时执行，初始化记分板

# 创建记分板（如果不存在）
scoreboard objectives add thief.data dummy
scoreboard objectives add thief.config dummy

# 设置默认归还延迟 = 6000 ticks (5分钟)
scoreboard players set #return_delay thief.config 6000

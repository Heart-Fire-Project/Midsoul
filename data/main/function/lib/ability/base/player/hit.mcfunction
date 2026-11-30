# 用于能力效果 - 视作一次击中
execute if data storage ms:mode {logic:"1"} run scoreboard players add @s temp.hit 1
execute if data storage ms:mode {logic:"1"} as @s[scores={setting.instant_rating=1}] run function main:lib/rating/1/guardian/hit

# 能力 | 视作一次击中不会进入擦刀，故此处无擦刀相关
scoreboard players set @s[scores={talent_1=4}] tick.talent_1 150000
scoreboard players set @s[scores={talent_2=4}] tick.talent_2 150000
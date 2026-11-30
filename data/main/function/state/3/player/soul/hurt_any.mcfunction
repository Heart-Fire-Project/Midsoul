# 受击 - 全部伤害类型
# 无伤判定失效
tag @s remove no_hit

# 没救了
execute at @s[scores={detect.die=1..}] run summon marker ~ ~0.2 ~ {Tags:[death_mark,new_death,game_entity]}
scoreboard players operation @n[tag=new_death] entity_id = @s entity_id
tp @n[tag=new_death] @s
tag @e[tag=new_death] remove new_death
scoreboard players set @s[scores={detect.die=1..}] detect.die 0
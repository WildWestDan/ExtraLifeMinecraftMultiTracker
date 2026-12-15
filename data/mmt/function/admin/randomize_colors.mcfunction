# Check if anyone needs a color
execute unless entity @a[tag=!mmt_active] run tellraw @s [{"text":"<Extra Life MMT> ","color":"yellow"},{"text":"All online players already have a color!","color":"white"}]
execute unless entity @a[tag=!mmt_active] run return 0

# Loop through unassigned players one by one
execute as @a[tag=!mmt_active] run function mmt:admin/assign_random_to_player
# Check if anyone needs a color
execute unless entity @a[tag=!mct_active] run tellraw @s [{"text":"<MCT> ","color":"yellow"},{"text":"All online players already have a color!","color":"white"}]
execute unless entity @a[tag=!mct_active] run return 0

# Loop through unassigned players one by one
execute as @a[tag=!mct_active] run function mct:admin/assign_random_to_player
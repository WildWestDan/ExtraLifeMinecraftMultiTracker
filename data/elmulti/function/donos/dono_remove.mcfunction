# Allow if player has a color OR if Group Mode is locked and player is admin
scoreboard players set #can_dono elmulti_const 0
execute if entity @s[tag=elmulti_active] run scoreboard players set #can_dono elmulti_const 1
execute if score #group_locked elmulti_const matches 1 if entity @s[tag=elmulti_admin] run scoreboard players set #can_dono elmulti_const 1

execute if score #can_dono elmulti_const matches 0 run tellraw @s [{"text":"Extra Life Tracker: ","color":"red"},{"text":"Claim a color first using ","color":"white"},{"text":"[/trigger ExtraLifeMultiTracker]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"/trigger ExtraLifeMultiTracker"}},{"text":".","color":"white"}]
execute if score #can_dono elmulti_const matches 0 run scoreboard players reset @s elmulti_dono_remove
execute if score #can_dono elmulti_const matches 0 run return 0

# Subtract from Group Total (clamped at 0)
scoreboard players operation #group_cents elmulti_const -= @s elmulti_dono_remove
execute if score #group_cents elmulti_const matches ..-1 run scoreboard players set #group_cents elmulti_const 0

# Subtract from Personal Total (only if player has a color)
execute if entity @s[tag=elmulti_active] store result storage elmulti:temp dono.id int 1 run scoreboard players get @s elmulti_player
execute if entity @s[tag=elmulti_active] store result storage elmulti:temp dono.amt int 1 run scoreboard players get @s elmulti_dono_remove
execute if entity @s[tag=elmulti_active] run function elmulti:donos/sub_personal_cents with storage elmulti:temp dono

# Update Personal & Group Displays
execute if entity @s[tag=elmulti_active] run function elmulti:donos/update_personal_display
function elmulti:donos/update_group_display

scoreboard players reset @s elmulti_dono_remove
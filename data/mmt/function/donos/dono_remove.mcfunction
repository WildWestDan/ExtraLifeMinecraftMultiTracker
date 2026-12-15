# Allow if player has a color OR if Group Mode is locked and player is admin
scoreboard players set #can_dono mmt_const 0
execute if entity @s[tag=mmt_active] run scoreboard players set #can_dono mmt_const 1
execute if score #group_locked mmt_const matches 1 if entity @s[tag=mmt_admin] run scoreboard players set #can_dono mmt_const 1

execute if score #can_dono mmt_const matches 0 run tellraw @s [{"text":"<Extra Life MMT> ","color":"red"},{"text":"Claim a color first using ","color":"white"},{"text":"[/trigger ExtraLifeMMT]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"/trigger ExtraLifeMMT"}},{"text":".","color":"white"}]
execute if score #can_dono mmt_const matches 0 run scoreboard players reset @s mmt_dono_remove
execute if score #can_dono mmt_const matches 0 run return 0

# Subtract from Group Total (clamped at 0)
scoreboard players operation #group_cents mmt_const -= @s mmt_dono_remove
execute if score #group_cents mmt_const matches ..-1 run scoreboard players set #group_cents mmt_const 0

# Subtract from Personal Total (only if player has a color)
execute if entity @s[tag=mmt_active] store result storage mmt:temp dono.id int 1 run scoreboard players get @s mmt_player
execute if entity @s[tag=mmt_active] store result storage mmt:temp dono.amt int 1 run scoreboard players get @s mmt_dono_remove
execute if entity @s[tag=mmt_active] run function mmt:donos/sub_personal_cents with storage mmt:temp dono

# Update Personal & Group Displays
execute if entity @s[tag=mmt_active] run function mmt:donos/update_personal_display
function mmt:donos/update_group_display

scoreboard players reset @s mmt_dono_remove
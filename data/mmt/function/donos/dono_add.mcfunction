# Allow if player has a color OR if Group Mode is locked and player is admin
scoreboard players set #can_dono mmt_const 0
execute if entity @s[tag=mmt_active] run scoreboard players set #can_dono mmt_const 1
execute if score #group_locked mmt_const matches 1 if entity @s[tag=mmt_grant_group_config] run scoreboard players set #can_dono mmt_const 1

execute if score #can_dono mmt_const matches 0 run tellraw @s [{"text":"<Extra Life MMT> ","color":"red"},{"text":"Claim a color first using ","color":"white"},{"text":"[trigger ExtraLifeMMT]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"trigger ExtraLifeMMT"}},{"text":".","color":"white"}]
execute if score #can_dono mmt_const matches 0 run scoreboard players reset @s mmt_dono_add
execute if score #can_dono mmt_const matches 0 run return 0

# Add to Group Total
scoreboard players operation #group_cents mmt_const += @s mmt_dono_add

# Add to Player's Personal Total
execute if entity @s[tag=mmt_active] store result storage mmt:temp dono.id int 1 run scoreboard players get @s mmt_player
execute if entity @s[tag=mmt_active] store result storage mmt:temp dono.amt int 1 run scoreboard players get @s mmt_dono_add
execute if entity @s[tag=mmt_active] run function mmt:donos/add_personal_cents with storage mmt:temp dono

# Format this donation for announcement
scoreboard players operation #d_dol mmt_const = @s mmt_dono_add
scoreboard players operation #d_cnt mmt_const = @s mmt_dono_add
scoreboard players operation #d_dol mmt_const /= #100 mmt_const
scoreboard players operation #d_cnt mmt_const %= #100 mmt_const

execute store result storage mmt:temp dono.dol int 1 run scoreboard players get #d_dol mmt_const
execute store result storage mmt:temp dono.cnt int 1 run scoreboard players get #d_cnt mmt_const
data modify storage mmt:temp dono.pad set value ""
execute if score #d_cnt mmt_const matches 0..9 run data modify storage mmt:temp dono.pad set value "0"

execute unless score #is_undo mmt_const matches 1 as @s run function mmt:donos/announce_dono with storage mmt:temp dono
execute unless score #is_undo mmt_const matches 1 run function mmt:donos/add_msg with storage mmt:temp dono

# Auto-switch Campaign -> Stretch if donations reached Campaign Goal
execute if entity @s[tag=mmt_active] run function mmt:boards/check_personal_dono_goal with storage mmt:temp dono
function mmt:admin/check_group_dono_goal

# Update Personal & Group Displays
execute if entity @s[tag=mmt_active] run function mmt:donos/update_personal_display
function mmt:donos/update_group_display

scoreboard players operation @s mmt_last_amt = @s mmt_dono_add

scoreboard players reset @s mmt_dono_add

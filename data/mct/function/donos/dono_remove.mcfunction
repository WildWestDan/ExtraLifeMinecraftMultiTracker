# Allow if player has a color OR if Group Mode is locked and player is admin
scoreboard players set #can_dono mct_const 0
execute if entity @s[tag=mct_active] run scoreboard players set #can_dono mct_const 1
execute if score #group_locked mct_const matches 1 if entity @s[tag=mct_grant_group_config] run scoreboard players set #can_dono mct_const 1

execute if score #can_dono mct_const matches 0 run tellraw @s [{"text":"<MCT> ","color":"red"},{"text":"Claim a color first using ","color":"white"},{"text":"[trigger MCT]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"trigger MCT"}},{"text":".","color":"white"}]
execute if score #can_dono mct_const matches 0 run scoreboard players reset @s mct_dono_remove
execute if score #can_dono mct_const matches 0 run return 0

# Prepare temp storage for personal check
execute if entity @s[tag=mct_active] store result storage mct:temp dono.id int 1 run scoreboard players get @s mct_player
execute if entity @s[tag=mct_active] store result storage mct:temp dono.amt int 1 run scoreboard players get @s mct_dono_remove

# Guard 1: If player has a personal total, prevent subtracting more than their personal balance
execute if entity @s[tag=mct_active] run function mct:donos/fetch_personal_cents with storage mct:temp dono
execute if entity @s[tag=mct_active] if score @s mct_dono_remove > #cur_p_cents mct_const run tellraw @s [{"text":"<MCT> ","color":"red"},{"text":"Cannot subtract more than your current personal total!","color":"white"}]
execute if entity @s[tag=mct_active] if score @s mct_dono_remove > #cur_p_cents mct_const run scoreboard players reset @s mct_dono_remove
execute if entity @s[tag=mct_active] if score @s mct_dono_remove > #cur_p_cents mct_const run return 0

# Guard 2: If colorless admin in locked Group Mode, prevent subtracting more than #group_cents
execute unless entity @s[tag=mct_active] if score @s mct_dono_remove > #group_cents mct_const run tellraw @s [{"text":"<MCT> ","color":"red"},{"text":"Cannot subtract more than the current group total!","color":"white"}]
execute unless entity @s[tag=mct_active] if score @s mct_dono_remove > #group_cents mct_const run scoreboard players reset @s mct_dono_remove
execute unless entity @s[tag=mct_active] if score @s mct_dono_remove > #group_cents mct_const run return 0

# Subtract from Group Total (clamped at 0 as a safety net)
scoreboard players operation #group_cents mct_const -= @s mct_dono_remove
execute if score #group_cents mct_const matches ..-1 run scoreboard players set #group_cents mct_const 0

# Subtract from Personal Total (only if player has a color)
execute if entity @s[tag=mct_active] run function mct:donos/sub_personal_cents with storage mct:temp dono

# Update Personal & Group Displays
execute if entity @s[tag=mct_active] run function mct:donos/update_personal_display
function mct:donos/update_group_display

scoreboard players operation #undo_amt mct_const = @s mct_dono_remove
function mct:donos/format_amt
execute unless score #is_undo mct_const matches 1 run function mct:donos/remove_msg with storage mct:temp undo

scoreboard players set @s mct_last_amt 0
scoreboard players operation @s mct_last_amt -= @s mct_dono_remove

scoreboard players reset @s mct_dono_remove
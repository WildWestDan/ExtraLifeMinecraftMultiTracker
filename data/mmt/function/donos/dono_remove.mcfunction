# Allow if player has a color OR if Group Mode is locked and player is admin
scoreboard players set #can_dono mmt_const 0
execute if entity @s[tag=mmt_active] run scoreboard players set #can_dono mmt_const 1
execute if score #group_locked mmt_const matches 1 if entity @s[tag=mmt_grant_group_config] run scoreboard players set #can_dono mmt_const 1

execute if score #can_dono mmt_const matches 0 run tellraw @s [{"text":"Extra Life Tracker: ","color":"red"},{"text":"Claim a color first using ","color":"white"},{"text":"[trigger ExtraLifeMMT]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"trigger ExtraLifeMMT"}},{"text":".","color":"white"}]
execute if score #can_dono mmt_const matches 0 run scoreboard players reset @s mmt_dono_remove
execute if score #can_dono mmt_const matches 0 run return 0

# Prepare temp storage for personal check
execute if entity @s[tag=mmt_active] store result storage mmt:temp dono.id int 1 run scoreboard players get @s mmt_player
execute if entity @s[tag=mmt_active] store result storage mmt:temp dono.amt int 1 run scoreboard players get @s mmt_dono_remove

# Guard 1: If player has a personal total, prevent subtracting more than their personal balance
execute if entity @s[tag=mmt_active] run function mmt:donos/fetch_personal_cents with storage mmt:temp dono
execute if entity @s[tag=mmt_active] if score @s mmt_dono_remove > #cur_p_cents mmt_const run tellraw @s [{"text":"Extra Life Tracker: ","color":"red"},{"text":"Cannot subtract more than your current personal total!","color":"white"}]
execute if entity @s[tag=mmt_active] if score @s mmt_dono_remove > #cur_p_cents mmt_const run scoreboard players reset @s mmt_dono_remove
execute if entity @s[tag=mmt_active] if score @s mmt_dono_remove > #cur_p_cents mmt_const run return 0

# Guard 2: If colorless admin in locked Group Mode, prevent subtracting more than #group_cents
execute unless entity @s[tag=mmt_active] if score @s mmt_dono_remove > #group_cents mmt_const run tellraw @s [{"text":"Extra Life Tracker: ","color":"red"},{"text":"Cannot subtract more than the current group total!","color":"white"}]
execute unless entity @s[tag=mmt_active] if score @s mmt_dono_remove > #group_cents mmt_const run scoreboard players reset @s mmt_dono_remove
execute unless entity @s[tag=mmt_active] if score @s mmt_dono_remove > #group_cents mmt_const run return 0

# Subtract from Group Total (clamped at 0 as a safety net)
scoreboard players operation #group_cents mmt_const -= @s mmt_dono_remove
execute if score #group_cents mmt_const matches ..-1 run scoreboard players set #group_cents mmt_const 0

# Subtract from Personal Total (only if player has a color)
execute if entity @s[tag=mmt_active] run function mmt:donos/sub_personal_cents with storage mmt:temp dono

# Update Personal & Group Displays
execute if entity @s[tag=mmt_active] run function mmt:donos/update_personal_display
function mmt:donos/update_group_display

scoreboard players operation #undo_amt mmt_const = @s mmt_dono_remove
function mmt:donos/format_amt
execute unless score #is_undo mmt_const matches 1 run function mmt:donos/remove_msg with storage mmt:temp undo

scoreboard players set @s mmt_last_amt 0
scoreboard players operation @s mmt_last_amt -= @s mmt_dono_remove

scoreboard players reset @s mmt_dono_remove
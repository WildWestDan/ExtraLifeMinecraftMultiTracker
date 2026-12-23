scoreboard players set #dono_ok mct_const 0

# Allow if player has a color OR if Group Mode is locked and player is admin
scoreboard players set #can_dono mct_const 0
execute if entity @s[tag=mct_active] run scoreboard players set #can_dono mct_const 1
execute if score #group_locked mct_const matches 1 if entity @s[tag=mct_grant_group_config] run scoreboard players set #can_dono mct_const 1

execute if score #can_dono mct_const matches 0 run tellraw @s [{"text":"<MCT> ","color":"red"},{"text":"Claim a color first using ","color":"white"},{"text":"[trigger MCT]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"trigger MCT"}},{"text":".","color":"white"}]
execute if score #can_dono mct_const matches 0 run scoreboard players reset @s mct_dono_remove
execute if score #can_dono mct_const matches 0 run return 0

# Decide whether this donation touches the group and server totals
scoreboard players set #affect_group mct_const 0
execute if score @s mct_server_optin matches 0 run scoreboard players set #affect_group mct_const 1
execute if score @s mct_server_optin matches 1 if score #dono_location mct_const matches 1 run scoreboard players set #affect_group mct_const 1
# Player picked "Just My Total" (also used by the Sync question below)
execute if score #dono_location mct_const matches 2 run scoreboard players set #affect_group mct_const 0
# Undo: reuse what the original donation did, not the current mode or location
execute if score #is_undo mct_const matches 1 run scoreboard players operation #affect_group mct_const = @s mct_last_grp

# A colorless admin has no personal total, so a "Just My Total" change would do nothing
execute unless entity @s[tag=mct_active] if score #affect_group mct_const matches 0 run tellraw @s [{"text":"<MCT> ","color":"red"},{"text":"You don't have a personal total. Use Include Group to change the group total.","color":"white"}]
execute unless entity @s[tag=mct_active] if score #affect_group mct_const matches 0 run scoreboard players reset @s mct_dono_remove
execute unless entity @s[tag=mct_active] if score #affect_group mct_const matches 0 run return 0

# Prepare temp storage for personal check
execute if entity @s[tag=mct_active] store result storage mct:temp dono.id int 1 run scoreboard players get @s mct_player
execute if entity @s[tag=mct_active] store result storage mct:temp dono.amt int 1 run scoreboard players get @s mct_dono_remove

# Guard 1: If player has a personal total, prevent subtracting more than their personal balance
execute if entity @s[tag=mct_active] run function mct:donos/fetch_personal_cents with storage mct:temp dono
execute if entity @s[tag=mct_active] if score @s mct_dono_remove > #cur_p_cents mct_const run tellraw @s [{"text":"<MCT> ","color":"red"},{"text":"Cannot subtract more than your current personal total!","color":"white"}]
execute if entity @s[tag=mct_active] if score @s mct_dono_remove > #cur_p_cents mct_const run return run scoreboard players reset @s mct_dono_remove


# Guard 1b: In split mode, on-server removals can't exceed the on-server total
execute if entity @s[tag=mct_active] run function mct:donos/fetch_server_cents with storage mct:temp dono
execute if entity @s[tag=mct_active] unless score #is_undo mct_const matches 1 if score @s mct_server_optin matches 1 if score #affect_group mct_const matches 1 if score @s mct_dono_remove > #cur_s_cents mct_const run tellraw @s [{"text":"<MCT> ","color":"red"},{"text":"Cannot subtract more than your current on-server total!","color":"white"}]
execute if entity @s[tag=mct_active] unless score #is_undo mct_const matches 1 if score @s mct_server_optin matches 1 if score #affect_group mct_const matches 1 if score @s mct_dono_remove > #cur_s_cents mct_const run return run scoreboard players reset @s mct_dono_remove

# Sync mode: removing more than this player put in the group -> ask which totals to change
execute if entity @s[tag=mct_active] unless score #is_undo mct_const matches 1 if score @s mct_server_optin matches 0 if score #dono_location mct_const matches 0 if score @s mct_dono_remove > #cur_s_cents mct_const run return run function mct:donos/ask_sync_remove with storage mct:temp dono

# Guard 2: Any removal that touches the group can't exceed #group_cents
execute if score #affect_group mct_const matches 1 if score @s mct_dono_remove > #group_cents mct_const run tellraw @s [{"text":"<MCT> ","color":"red"},{"text":"Cannot subtract more than the current group total!","color":"white"}]
execute if score #affect_group mct_const matches 1 if score @s mct_dono_remove > #group_cents mct_const run return run scoreboard players reset @s mct_dono_remove

# Subtract from Group Total (clamped at 0 as a safety net)
execute if score #affect_group mct_const matches 1 run scoreboard players operation #group_cents mct_const -= @s mct_dono_remove
execute if score #group_cents mct_const matches ..-1 run scoreboard players set #group_cents mct_const 0

# Subtract from Personal Total
execute if entity @s[tag=mct_active] run function mct:donos/sub_personal_cents with storage mct:temp dono

# Subtract from Server total when this removal counts toward the group
execute if entity @s[tag=mct_active] if score #affect_group mct_const matches 1 run function mct:donos/sub_server_cents with storage mct:temp dono

# Update Personal & Group Displays
execute if entity @s[tag=mct_active] run function mct:donos/update_personal_display
function mct:donos/update_group_display

scoreboard players operation #undo_amt mct_const = @s mct_dono_remove
function mct:donos/format_amt
execute unless score #is_undo mct_const matches 1 run function mct:donos/remove_msg with storage mct:temp undo

scoreboard players set @s mct_last_amt 0
scoreboard players operation @s mct_last_amt -= @s mct_dono_remove
scoreboard players operation @s mct_last_grp = #affect_group mct_const

scoreboard players set #dono_ok mct_const 1
scoreboard players reset @s mct_dono_remove
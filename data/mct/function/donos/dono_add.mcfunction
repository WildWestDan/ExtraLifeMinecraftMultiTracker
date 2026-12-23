scoreboard players set #dono_ok mct_const 0

# Allow if player has a color OR if Group Mode is locked and player is admin
scoreboard players set #can_dono mct_const 0
execute if entity @s[tag=mct_active] run scoreboard players set #can_dono mct_const 1
execute if score #group_locked mct_const matches 1 if entity @s[tag=mct_grant_group_config] run scoreboard players set #can_dono mct_const 1

execute if score #can_dono mct_const matches 0 run tellraw @s [{"text":"<MCT> ","color":"red"},{"text":"Claim a color first using ","color":"white"},{"text":"[trigger MCT]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"trigger MCT"}},{"text":".","color":"white"}]
execute if score #can_dono mct_const matches 0 run scoreboard players reset @s mct_dono_add
execute if score #can_dono mct_const matches 0 run return 0
# Decide whether this donation touches the group and server totals
scoreboard players set #affect_group mct_const 0
execute if score @s mct_server_optin matches 0 run scoreboard players set #affect_group mct_const 1
execute if score @s mct_server_optin matches 1 if score #dono_location mct_const matches 1 run scoreboard players set #affect_group mct_const 1
# Undo: reuse what the original donation did, not the current mode or location
execute if score #is_undo mct_const matches 1 run scoreboard players operation #affect_group mct_const = @s mct_last_grp

# A colorless admin has no personal total, so a "Just My Total" change would do nothing
execute unless entity @s[tag=mct_active] if score #affect_group mct_const matches 0 run tellraw @s [{"text":"<MCT> ","color":"red"},{"text":"You don't have a personal total. Use Include Group to change the group total.","color":"white"}]
execute unless entity @s[tag=mct_active] if score #affect_group mct_const matches 0 run scoreboard players reset @s mct_dono_add
execute unless entity @s[tag=mct_active] if score #affect_group mct_const matches 0 run return 0

# Add to Group Total
execute if score #affect_group mct_const matches 1 run scoreboard players operation #group_cents mct_const += @s mct_dono_add

# Add to Player's Personal Total
execute if entity @s[tag=mct_active] store result storage mct:temp dono.id int 1 run scoreboard players get @s mct_player
execute if entity @s[tag=mct_active] store result storage mct:temp dono.amt int 1 run scoreboard players get @s mct_dono_add
execute if entity @s[tag=mct_active] run function mct:donos/add_personal_cents with storage mct:temp dono

# Add to Server total when this donation counts toward the group
execute if entity @s[tag=mct_active] if score #affect_group mct_const matches 1 run function mct:donos/add_server_cents with storage mct:temp dono

# Format this donation for announcement
scoreboard players operation #d_dol mct_const = @s mct_dono_add
scoreboard players operation #d_cnt mct_const = @s mct_dono_add
scoreboard players operation #d_dol mct_const /= #100 mct_const
scoreboard players operation #d_cnt mct_const %= #100 mct_const

execute store result storage mct:temp dono.dol int 1 run scoreboard players get #d_dol mct_const
execute store result storage mct:temp dono.cnt int 1 run scoreboard players get #d_cnt mct_const
data modify storage mct:temp dono.pad set value ""
execute if score #d_cnt mct_const matches 0..9 run data modify storage mct:temp dono.pad set value "0"

execute unless score #is_undo mct_const matches 1 if score #affect_group mct_const matches 1 run function mct:donos/announce_dono with storage mct:temp dono
execute unless score #is_undo mct_const matches 1 run function mct:donos/add_msg with storage mct:temp dono

# Auto-switch Campaign -> Stretch if donations reached Campaign Goal
execute if entity @s[tag=mct_active] run function mct:boards/check_personal_dono_goal with storage mct:temp dono
function mct:admin/check_group_dono_goal

# Update Personal & Group Displays
execute if entity @s[tag=mct_active] run function mct:donos/update_personal_display
function mct:donos/update_group_display

scoreboard players operation @s mct_last_amt = @s mct_dono_add
scoreboard players operation @s mct_last_grp = #affect_group mct_const

scoreboard players set #dono_ok mct_const 1
scoreboard players reset @s mct_dono_add
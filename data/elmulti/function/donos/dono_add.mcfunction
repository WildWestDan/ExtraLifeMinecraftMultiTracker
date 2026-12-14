execute unless entity @s[tag=elmulti_active] run tellraw @s [{"text":"[EL Multi-Tracker] ","color":"red"},{"text":"Claim a team color first using ","color":"white"},{"text":"[/trigger elmulti]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"/trigger elmulti"}},{"text":".","color":"white"}]
execute unless entity @s[tag=elmulti_active] run scoreboard players reset @s dono_add
execute unless entity @s[tag=elmulti_active] run return 0

# Add to Group Total
scoreboard players operation #group_cents elmulti_const += @s dono_add

# Add to Player's Personal Total
execute store result storage elmulti:temp dono.id int 1 run scoreboard players get @s elmulti_player
execute store result storage elmulti:temp dono.amt int 1 run scoreboard players get @s dono_add
function elmulti:donos/add_personal_cents with storage elmulti:temp dono

# Format this donation for announcement
scoreboard players operation #d_dol elmulti_const = @s dono_add
scoreboard players operation #d_cnt elmulti_const = @s dono_add
scoreboard players operation #d_dol elmulti_const /= #100 elmulti_const
scoreboard players operation #d_cnt elmulti_const %= #100 elmulti_const

execute store result storage elmulti:temp dono.dol int 1 run scoreboard players get #d_dol elmulti_const
execute store result storage elmulti:temp dono.cnt int 1 run scoreboard players get #d_cnt elmulti_const
data modify storage elmulti:temp dono.pad set value ""
execute if score #d_cnt elmulti_const matches 0..9 run data modify storage elmulti:temp dono.pad set value "0"

execute as @s run function elmulti:donos/announce_dono with storage elmulti:temp dono

# Update Personal & Group Displays
function elmulti:donos/update_personal_display
function elmulti:donos/update_group_display

scoreboard players reset @s dono_add
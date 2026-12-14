# Count active claimed slots
scoreboard players set #active_count elmulti_const 0
scoreboard players set #chk_i elmulti_const 0
function elmulti:boards/count_slots_loop

# 1. If 2+ active fundraisers -> Always Group Mode
execute if score #active_count elmulti_const matches 2.. run scoreboard players set #is_group_mode elmulti_const 1
execute if score #active_count elmulti_const matches 2.. if score #hide_global elmulti_const matches 1 run scoreboard players set #hide_global elmulti_const 0
execute if score #active_count elmulti_const matches 2.. run scoreboard objectives setdisplay sidebar elmulti_global
execute if score #active_count elmulti_const matches 2.. run scoreboard players display name .Header elmulti_global {"text":"GROUP MILESTONES","color":"gold"}

# 2. If 0 or 1 active fundraisers AND #group_locked = 1 -> Stay in Group Mode
execute if score #active_count elmulti_const matches ..1 if score #group_locked elmulti_const matches 1 run scoreboard players set #is_group_mode elmulti_const 1

# Prompt admins if we just dropped from 2+ players down to 1 while #group_locked = 1
execute if score #active_count elmulti_const matches 1 if score #prev_active_count elmulti_const matches 2.. if score #group_locked elmulti_const matches 1 run tellraw @a[tag=elmulti_admin] [{"text":"Extra Life Admin: ","color":"aqua"},{"text":"Only 1 fundraiser remains, but Group Mode is locked. ","color":"white"},{"text":"[Keep Group Mode]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"/trigger elmulti_admin set 10"}},{"text":" ","color":"white"},{"text":"[Switch to Solo Mode]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"/trigger elmulti_admin set 11"}}]

# 3. If 0 or 1 active fundraisers AND NOT locked -> Solo Mode
execute if score #active_count elmulti_const matches ..1 unless score #group_locked elmulti_const matches 1 run scoreboard players set #is_group_mode elmulti_const 0
execute if score #active_count elmulti_const matches ..1 unless score #group_locked elmulti_const matches 1 run scoreboard players display name .Header elmulti_global {"text":"MY MILESTONES","color":"gold"}
execute if score #active_count elmulti_const matches 1 unless score #group_locked elmulti_const matches 1 run function elmulti:boards/mirror_solo_to_global

# Save count for next comparison & refresh displays
scoreboard players operation #prev_active_count elmulti_const = #active_count elmulti_const
function elmulti:donos/update_group_display
function elmulti:boards/refresh_all_personal_totals
# Count active claimed slots
scoreboard players set #active_count elmulti_const 0
scoreboard players set #chk_i elmulti_const 0
function elmulti:boards/count_slots_loop

# Group Mode (2+ active fundraisers)
execute if score #active_count elmulti_const matches 2.. run scoreboard players set #is_group_mode elmulti_const 1
execute if score #active_count elmulti_const matches 2.. if score #hide_global elmulti_const matches 1 run scoreboard players set #hide_global elmulti_const 0
execute if score #active_count elmulti_const matches 2.. run scoreboard objectives setdisplay sidebar elmulti_global
execute if score #active_count elmulti_const matches 2.. run scoreboard players display name .Header elmulti_global {"text":"GROUP MILESTONES","color":"gold"}

# Solo Mode (0 or 1 active fundraisers)
execute if score #active_count elmulti_const matches ..1 run scoreboard players set #is_group_mode elmulti_const 0
execute if score #active_count elmulti_const matches ..1 run scoreboard players display name .Header elmulti_global {"text":"MY MILESTONES","color":"gold"}
execute if score #active_count elmulti_const matches 1 run function elmulti:boards/mirror_solo_to_global

# Refresh group display
function elmulti:donos/update_group_display
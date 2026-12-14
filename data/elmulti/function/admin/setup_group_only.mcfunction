tag @s add elmulti_joined
tag @s remove elmulti_setup_pending

scoreboard players set #group_locked elmulti_const 1
scoreboard players set #is_group_mode elmulti_const 1
scoreboard players set #hide_global elmulti_const 0
scoreboard objectives setdisplay sidebar elmulti_global
scoreboard players display name .Header elmulti_global {"text":"GROUP MILESTONES","color":"gold"}

function elmulti:donos/update_group_display
tellraw @s [{"text":"Extra Life Admin: ","color":"aqua"},{"text":"Configured for ","color":"white"},{"text":"Group Total Only","color":"yellow"},{"text":" mode!","color":"white"}]
function elmulti:admin/give_group_book
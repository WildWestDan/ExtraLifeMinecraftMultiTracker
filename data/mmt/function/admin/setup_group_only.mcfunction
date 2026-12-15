tag @s add mmt_joined
tag @s remove mmt_setup_pending

scoreboard players set #group_locked mmt_const 1
scoreboard players set #is_group_mode mmt_const 1
scoreboard players set #hide_global mmt_const 0
scoreboard objectives setdisplay sidebar mmt_global

function mmt:donos/update_group_display
tellraw @s [{"text":"<Extra Life MMT> ","color":"aqua"},{"text":"Configured for ","color":"white"},{"text":"Group Total Only","color":"yellow"},{"text":" mode!","color":"white"}]
function mmt:admin/give_group_book
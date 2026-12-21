tag @s add mmt_joined
tag @s remove mmt_setup_pending

scoreboard players set #group_locked mmt_const 1
scoreboard players set #hide_global mmt_const 0
scoreboard objectives setdisplay sidebar mmt_global

function mmt:boards/sync_solo_mode
tellraw @s [{"text":"<Extra Life MMT> ","color":"aqua"},{"text":"Configured for ","color":"white"},{"text":"Group Total Only","color":"yellow"},{"text":" mode!","color":"white"}]
function mmt:admin/give_group_book
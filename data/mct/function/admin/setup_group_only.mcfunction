tag @s add mct_joined
tag @s remove mct_setup_pending

scoreboard players set #group_locked mct_const 1
scoreboard players set #hide_global mct_const 0
scoreboard objectives setdisplay sidebar mct_global

function mct:boards/sync_solo_mode
tellraw @s [{"text":"<MCT> ","color":"aqua"},{"text":"Configured for ","color":"white"},{"text":"Group Total Only","color":"yellow"},{"text":" mode!","color":"white"}]
function mct:admin/give_group_book
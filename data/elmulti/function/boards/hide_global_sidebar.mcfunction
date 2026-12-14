# Prevent hiding if 2+ fundraisers are active
execute if score #is_group_mode elmulti_const matches 1 run tellraw @s [{"text":"<Extra Life Tracker> ","color":"red"},{"text":"Group Mode is active (2+ fundraisers), so the global sidebar stays on.","color":"white"}]
execute if score #is_group_mode elmulti_const matches 1 run return 0

scoreboard players set #hide_global elmulti_const 1
scoreboard objectives setdisplay sidebar
tellraw @s [{"text":"<Extra Life Tracker> ","color":"aqua"},{"text":"Global sidebar is now ","color":"white"},{"text":"hidden","color":"yellow"},{"text":" from other players on the server.","color":"white"}]
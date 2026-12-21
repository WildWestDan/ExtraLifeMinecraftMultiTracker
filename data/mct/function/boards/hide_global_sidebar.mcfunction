# Prevent hiding if 2+ fundraisers are active
execute if score #is_group_mode mct_const matches 1 run tellraw @s [{"text":"<MCT> ","color":"aqua"},{"text":"Group Mode is active (2+ fundraisers), so the global Display stays on.","color":"white"}]
execute if score #is_group_mode mct_const matches 1 run return 0

scoreboard players set #hide_global mct_const 1
scoreboard objectives setdisplay sidebar
tellraw @s [{"text":"<MCT> ","color":"aqua"},{"text":"Global Display is now ","color":"white"},{"text":"hidden","color":"yellow"},{"text":" from other players on the server.","color":"white"}]
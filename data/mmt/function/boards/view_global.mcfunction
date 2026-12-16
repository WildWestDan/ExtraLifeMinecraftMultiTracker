# In Solo Mode (0 or 1 fundraisers, not locked): turn on global sidebar for the server and view it
execute if score #is_group_mode mmt_const matches 0 run function mmt:boards/show_global_sidebar
execute if score #is_group_mode mmt_const matches 0 run team leave @s
execute if score #is_group_mode mmt_const matches 0 run tag @s add mmt_global_view
execute if score #is_group_mode mmt_const matches 0 run return 0

# In Group Mode: switch just this player to the Group Tracker
team leave @s
tag @s add mmt_global_view
scoreboard objectives setdisplay sidebar mmt_global
tellraw @s [{"text":"<Extra Life MMT> ","color":"aqua"},{"text":"Switched to the ","color":"white"},{"text":"Global Display","color":"yellow"},{"text":".","color":"white"}]
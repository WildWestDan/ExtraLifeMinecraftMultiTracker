execute unless entity @s[tag=elmulti_active] run return 0

# Copy player's slot ID (1..16)
execute store result storage elmulti:temp view.id int 1 run scoreboard players get @s elmulti_player

# If currently on Global View -> switch back to Personal Team
execute if entity @s[tag=elmulti_global_view] run function elmulti:onboarding/set_personal_view with storage elmulti:temp view
execute if entity @s[tag=elmulti_global_view] run return 1

# Otherwise -> switch to Global View
team leave @s
tag @s add elmulti_global_view
tellraw @s [{"text":"<Extra Life Tracker> ","color":"aqua"},{"text":"Switched to ","color":"white"},{"text":"Global Sidebar","color":"yellow"},{"text":". ","color":"white"},{"text":"[Back to Personal]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"/trigger elmulti_view set 1"}}]

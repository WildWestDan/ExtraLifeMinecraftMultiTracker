execute unless score #initialized elmulti_const matches 1 run tellraw @s [{"text":"[EL Multi-Tracker] ","color":"red"},{"text":"Not initialized yet. Ask an admin to run ","color":"white"},{"text":"[/function elmulti:init]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"/function elmulti:init"}}]
execute unless score #initialized elmulti_const matches 1 run return 0

execute unless entity @s[tag=elmulti_active] run dialog show @s elmulti:onboarding
execute if entity @s[tag=elmulti_active] run dialog show @s elmulti:main_menu
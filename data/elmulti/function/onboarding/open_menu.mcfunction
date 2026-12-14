execute unless score #initialized elmulti_const matches 1 run tellraw @s [{"text":"<Extra Life Tracker> ","color":"red"},{"text":"Not initialized yet. Admin's can ","color":"white"},{"text":"[Click Here]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"/function elmulti:init"}}]
execute unless score #initialized elmulti_const matches 1 run return 0

execute unless entity @s[tag=elmulti_active] run dialog show @s elmulti:onboarding
execute if entity @s[tag=elmulti_active] run dialog show @s elmulti:main_menu
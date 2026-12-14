execute unless entity @s[tag=elmulti_active] run return 0

execute store result storage elmulti:temp gm.id int 1 run scoreboard players get @s elmulti_player
function elmulti:milestones/flip_goal_mode with storage elmulti:temp gm
execute unless entity @s[tag=mct_active] run return 0

execute store result storage mct:temp gm.id int 1 run scoreboard players get @s mct_player
function mct:milestones/flip_goal_mode with storage mct:temp gm
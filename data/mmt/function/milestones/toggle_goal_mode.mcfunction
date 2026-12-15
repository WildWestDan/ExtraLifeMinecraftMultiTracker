execute unless entity @s[tag=mmt_active] run return 0

execute store result storage mmt:temp gm.id int 1 run scoreboard players get @s mmt_player
function mmt:milestones/flip_goal_mode with storage mmt:temp gm
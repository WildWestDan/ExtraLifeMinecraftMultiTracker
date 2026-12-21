execute unless entity @s[tag=mct_active] run return 0

execute store result storage mct:temp ms.id int 1 run scoreboard players get @s mct_player
function mct:milestones/build_picker_list with storage mct:temp ms
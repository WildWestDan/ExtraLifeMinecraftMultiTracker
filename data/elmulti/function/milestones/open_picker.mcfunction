execute unless entity @s[tag=elmulti_active] run return 0

execute store result storage elmulti:temp ms.id int 1 run scoreboard players get @s elmulti_player
function elmulti:milestones/build_picker_list with storage elmulti:temp ms
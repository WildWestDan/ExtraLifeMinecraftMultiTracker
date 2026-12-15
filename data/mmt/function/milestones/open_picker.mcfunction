execute unless entity @s[tag=mmt_active] run return 0

execute store result storage mmt:temp ms.id int 1 run scoreboard players get @s mmt_player
function mmt:milestones/build_picker_list with storage mmt:temp ms
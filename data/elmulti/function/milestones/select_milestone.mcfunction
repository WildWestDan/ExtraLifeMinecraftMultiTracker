execute unless entity @s[tag=elmulti_active] run return 0

execute store result storage elmulti:temp sel.id int 1 run scoreboard players get @s elmulti_player
scoreboard players operation #sel_idx elmulti_const = @s milestones
scoreboard players remove #sel_idx elmulti_const 2

function elmulti:milestones/render_personal_milestones with storage elmulti:temp sel
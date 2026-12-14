execute unless entity @s[tag=elmulti_active] run return 0

execute store result storage elmulti:temp sel.id int 1 run scoreboard players get @s elmulti_player
scoreboard players operation #sel_idx elmulti_const = @s milestones
scoreboard players remove #sel_idx elmulti_const 2

function elmulti:milestones/render_personal_milestones with storage elmulti:temp sel

# If Solo Fundraiser, sync the global scorebaord to those milestones
execute if score #is_group_mode elmulti_const matches 0 run scoreboard players operation @s elmulti_admin = @s milestones
execute if score #is_group_mode elmulti_const matches 0 run scoreboard players add @s elmulti_admin 198
execute if score #is_group_mode elmulti_const matches 0 run function elmulti:admin/select_group_milestone
execute if score #is_group_mode elmulti_const matches 0 run scoreboard players reset @s elmulti_admin
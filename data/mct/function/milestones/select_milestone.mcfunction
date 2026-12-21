execute unless entity @s[tag=mct_active] run return 0

execute store result storage mct:temp sel.id int 1 run scoreboard players get @s mct_player
scoreboard players operation #sel_idx mct_const = @s milestones
scoreboard players remove #sel_idx mct_const 2

function mct:milestones/render_personal_milestones with storage mct:temp sel

# If Solo Fundraiser, sync the global scorebaord to those milestones
execute if score #is_group_mode mct_const matches 0 run scoreboard players operation @s mct_admin = @s milestones
execute if score #is_group_mode mct_const matches 0 run scoreboard players add @s mct_admin 198
execute if score #is_group_mode mct_const matches 0 run function mct:admin/select_group_milestone
execute if score #is_group_mode mct_const matches 0 run scoreboard players reset @s mct_admin
execute unless entity @s[tag=mmt_active] run return 0

execute store result storage mmt:temp sel.id int 1 run scoreboard players get @s mmt_player
scoreboard players operation #sel_idx mmt_const = @s milestones
scoreboard players remove #sel_idx mmt_const 2

function mmt:milestones/render_personal_milestones with storage mmt:temp sel

# If Solo Fundraiser, sync the global scorebaord to those milestones
execute if score #is_group_mode mmt_const matches 0 run scoreboard players operation @s mmt_admin = @s milestones
execute if score #is_group_mode mmt_const matches 0 run scoreboard players add @s mmt_admin 198
execute if score #is_group_mode mmt_const matches 0 run function mmt:admin/select_group_milestone
execute if score #is_group_mode mmt_const matches 0 run scoreboard players reset @s mmt_admin
execute if data storage mmt:global data{goal_mode:"stretch"} run scoreboard players set #was_stretch mmt_const 1
execute unless data storage mmt:global data{goal_mode:"stretch"} run scoreboard players set #was_stretch mmt_const 0

execute if score #was_stretch mmt_const matches 0 run data modify storage mmt:global data.goal_mode set value "stretch"
execute if score #was_stretch mmt_const matches 1 run data modify storage mmt:global data.goal_mode set value "campaign"

function mmt:admin/update_group_goal
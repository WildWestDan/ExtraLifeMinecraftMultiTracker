execute if data storage mmt:global data{stretch_goal:"Not Set"} run return 0
execute if data storage mmt:global data{stretch_goal:""} run return 0
execute if data storage mmt:global data{stretch_goal:" "} run return 0

$data modify storage mmt:temp num.raw set from storage mmt:global data.milestones[$(idx)].amt
function mmt:milestones/parse_dollar
scoreboard players operation #ms_val mmt_const = #parsed_num mmt_const

data modify storage mmt:temp num.raw set from storage mmt:global data.campaign_goal
function mmt:milestones/parse_dollar
scoreboard players operation #cg_val mmt_const = #parsed_num mmt_const

execute if score #ms_val mmt_const >= #cg_val mmt_const run data modify storage mmt:global data.goal_mode set value "stretch"
execute if score #ms_val mmt_const < #cg_val mmt_const run data modify storage mmt:global data.goal_mode set value "campaign"
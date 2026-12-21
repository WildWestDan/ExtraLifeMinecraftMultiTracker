execute if data storage mct:global data{stretch_goal:"Not Set"} run return 0
execute if data storage mct:global data{stretch_goal:""} run return 0
execute if data storage mct:global data{stretch_goal:" "} run return 0

$data modify storage mct:temp num.raw set from storage mct:global data.milestones[$(idx)].amt
function mct:milestones/parse_dollar
scoreboard players operation #ms_val mct_const = #parsed_num mct_const

data modify storage mct:temp num.raw set from storage mct:global data.campaign_goal
function mct:milestones/parse_dollar
scoreboard players operation #cg_val mct_const = #parsed_num mct_const

execute if score #ms_val mct_const > #cg_val mct_const run data modify storage mct:global data.goal_mode set value "stretch"
execute if score #ms_val mct_const < #cg_val mct_const run data modify storage mct:global data.goal_mode set value "campaign"
execute if data storage elmulti:global data{stretch_goal:"Not Set"} run return 0
execute if data storage elmulti:global data{stretch_goal:""} run return 0
execute if data storage elmulti:global data{stretch_goal:" "} run return 0

$data modify storage elmulti:temp num.raw set from storage elmulti:global data.milestones[$(idx)].amt
function elmulti:milestones/parse_dollar
scoreboard players operation #ms_val elmulti_const = #parsed_num elmulti_const

data modify storage elmulti:temp num.raw set from storage elmulti:global data.campaign_goal
function elmulti:milestones/parse_dollar
scoreboard players operation #cg_val elmulti_const = #parsed_num elmulti_const

execute if score #ms_val elmulti_const >= #cg_val elmulti_const run data modify storage elmulti:global data.goal_mode set value "stretch"
execute if score #ms_val elmulti_const < #cg_val elmulti_const run data modify storage elmulti:global data.goal_mode set value "campaign"
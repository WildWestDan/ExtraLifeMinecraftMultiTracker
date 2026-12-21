# Only check if a stretch goal is actually set
$execute if data storage mct:players p$(id){stretch_goal:"Not Set"} run return 0
$execute if data storage mct:players p$(id){stretch_goal:""} run return 0
$execute if data storage mct:players p$(id){stretch_goal:" "} run return 0

# Parse selected milestone amount -> #ms_val
$data modify storage mct:temp num.raw set from storage mct:players p$(id).milestones[$(idx)].amt
function mct:milestones/parse_dollar
scoreboard players operation #ms_val mct_const = #parsed_num mct_const

# Parse campaign goal -> #cg_val
$data modify storage mct:temp num.raw set from storage mct:players p$(id).campaign_goal
function mct:milestones/parse_dollar
scoreboard players operation #cg_val mct_const = #parsed_num mct_const

# If selected milestone >= campaign goal -> switch to stretch; otherwise -> campaign
$execute if score #ms_val mct_const > #cg_val mct_const run data modify storage mct:players p$(id).goal_mode set value "stretch"
$execute if score #ms_val mct_const < #cg_val mct_const run data modify storage mct:players p$(id).goal_mode set value "campaign"
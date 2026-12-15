# Only check if a stretch goal is actually set
$execute if data storage mmt:players p$(id){stretch_goal:"Not Set"} run return 0
$execute if data storage mmt:players p$(id){stretch_goal:""} run return 0
$execute if data storage mmt:players p$(id){stretch_goal:" "} run return 0

# Parse selected milestone amount -> #ms_val
$data modify storage mmt:temp num.raw set from storage mmt:players p$(id).milestones[$(idx)].amt
function mmt:milestones/parse_dollar
scoreboard players operation #ms_val mmt_const = #parsed_num mmt_const

# Parse campaign goal -> #cg_val
$data modify storage mmt:temp num.raw set from storage mmt:players p$(id).campaign_goal
function mmt:milestones/parse_dollar
scoreboard players operation #cg_val mmt_const = #parsed_num mmt_const

# If selected milestone >= campaign goal -> switch to stretch; otherwise -> campaign
$execute if score #ms_val mmt_const >= #cg_val mmt_const run data modify storage mmt:players p$(id).goal_mode set value "stretch"
$execute if score #ms_val mmt_const < #cg_val mmt_const run data modify storage mmt:players p$(id).goal_mode set value "campaign"
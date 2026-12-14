# Only check if a stretch goal is actually set
$execute if data storage elmulti:players p$(id){stretch_goal:"Not Set"} run return 0
$execute if data storage elmulti:players p$(id){stretch_goal:""} run return 0
$execute if data storage elmulti:players p$(id){stretch_goal:" "} run return 0

# Parse selected milestone amount -> #ms_val
$data modify storage elmulti:temp num.raw set from storage elmulti:players p$(id).milestones[$(idx)].amt
function elmulti:milestones/parse_dollar
scoreboard players operation #ms_val elmulti_const = #parsed_num elmulti_const

# Parse campaign goal -> #cg_val
$data modify storage elmulti:temp num.raw set from storage elmulti:players p$(id).campaign_goal
function elmulti:milestones/parse_dollar
scoreboard players operation #cg_val elmulti_const = #parsed_num elmulti_const

# If selected milestone >= campaign goal -> switch to stretch; otherwise -> campaign
$execute if score #ms_val elmulti_const >= #cg_val elmulti_const run data modify storage elmulti:players p$(id).goal_mode set value "stretch"
$execute if score #ms_val elmulti_const < #cg_val elmulti_const run data modify storage elmulti:players p$(id).goal_mode set value "campaign"
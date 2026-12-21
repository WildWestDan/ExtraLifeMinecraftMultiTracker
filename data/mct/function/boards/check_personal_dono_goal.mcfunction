# Only check if currently in "campaign" mode and a stretch goal is set
$execute unless data storage mct:players p$(id){goal_mode:"campaign"} run return 0
$execute if data storage mct:players p$(id){stretch_goal:"Not Set"} run return 0
$execute if data storage mct:players p$(id){stretch_goal:""} run return 0
$execute if data storage mct:players p$(id){stretch_goal:" "} run return 0

# Parse campaign goal -> #cg_val (whole dollars)
$data modify storage mct:temp num.raw set from storage mct:players p$(id).campaign_goal
function mct:milestones/parse_dollar
scoreboard players operation #cg_val mct_const = #parsed_num mct_const
execute if score #cg_val mct_const matches ..0 run return 0

# Read player's total cents from storage and convert to whole dollars -> #raised_dol
$execute store result score #raised_dol mct_const run data get storage mct:players p$(id).cents
scoreboard players operation #raised_dol mct_const /= #100 mct_const

# If raised dollars >= campaign goal -> flip to stretch and refresh goal line
$execute if score #raised_dol mct_const >= #cg_val mct_const run data modify storage mct:players p$(id).goal_mode set value "stretch"
$execute if score #raised_dol mct_const >= #cg_val mct_const run function mct:boards/update_personal_goal {id:$(id)}
execute if score #raised_dol mct_const >= #cg_val mct_const if score #is_group_mode mct_const matches 0 run function mct:boards/mirror_solo_to_global
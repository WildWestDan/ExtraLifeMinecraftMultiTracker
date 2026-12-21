# Only check if currently in "campaign" mode and a stretch goal is set
execute unless data storage mct:global data{goal_mode:"campaign"} run return 0
execute if data storage mct:global data{stretch_goal:"Not Set"} run return 0
execute if data storage mct:global data{stretch_goal:""} run return 0
execute if data storage mct:global data{stretch_goal:" "} run return 0

# Parse group campaign goal -> #cg_val (whole dollars)
data modify storage mct:temp num.raw set from storage mct:global data.campaign_goal
function mct:milestones/parse_dollar
scoreboard players operation #cg_val mct_const = #parsed_num mct_const
execute if score #cg_val mct_const matches ..0 run return 0

# Convert group total cents into whole dollars -> #raised_dol
scoreboard players operation #raised_dol mct_const = #group_cents mct_const
scoreboard players operation #raised_dol mct_const /= #100 mct_const

# If raised dollars >= group campaign goal -> flip to stretch and refresh group goal line
execute if score #raised_dol mct_const >= #cg_val mct_const run data modify storage mct:global data.goal_mode set value "stretch"
execute if score #raised_dol mct_const >= #cg_val mct_const run function mct:admin/update_group_goal
scoreboard players set #has_saved mct_const 0
$execute unless data storage mct:players p$(id){campaign_goal:"Not Set"} run scoreboard players set #has_saved mct_const 1
$execute store result score #saved_len mct_const run data get storage mct:players p$(id).milestones
execute if score #saved_len mct_const matches 1.. run scoreboard players set #has_saved mct_const 1
execute if score #has_saved mct_const matches 0 run return 0

# Build Page 1 from campaign_goal & stretch_goal
data modify storage mct:temp export.pages set value []
$data modify storage mct:temp export.cg set from storage mct:players p$(id).campaign_goal
$data modify storage mct:temp export.sg set from storage mct:players p$(id).stretch_goal
$execute if data storage mct:players p$(id){stretch_goal:"Not Set"} run data modify storage mct:temp export.sg set value ""

function mct:books/build_page1 with storage mct:temp export

# Loop through saved milestones to build Pages 2+
scoreboard players set #exp_i mct_const 0
execute if score #exp_i mct_const < #saved_len mct_const run function mct:books/export_ms_loop

# Spawn the pre-filled book via macro
function mct:books/give_prefilled_book with storage mct:temp export

tellraw @s [{"text":"<MCT> ","color":"aqua"},{"text":"Here's your saved Milestone Book! Edit any page, hold it in your main hand, and click ","color":"white"},{"text":"[Save Book]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"trigger mct_admin set 2"}},{"text":" to update your Goals and Milestones.","color":"white"}]
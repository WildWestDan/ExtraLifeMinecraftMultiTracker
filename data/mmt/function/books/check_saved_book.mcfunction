scoreboard players set #has_saved mmt_const 0
$execute unless data storage mmt:players p$(id){campaign_goal:"Not Set"} run scoreboard players set #has_saved mmt_const 1
$execute store result score #saved_len mmt_const run data get storage mmt:players p$(id).milestones
execute if score #saved_len mmt_const matches 1.. run scoreboard players set #has_saved mmt_const 1
execute if score #has_saved mmt_const matches 0 run return 0

# Build Page 1 from campaign_goal & stretch_goal
data modify storage mmt:temp export.pages set value []
$data modify storage mmt:temp export.cg set from storage mmt:players p$(id).campaign_goal
$data modify storage mmt:temp export.sg set from storage mmt:players p$(id).stretch_goal
$execute if data storage mmt:players p$(id){stretch_goal:"Not Set"} run data modify storage mmt:temp export.sg set value ""

function mmt:books/build_page1 with storage mmt:temp export

# Loop through saved milestones to build Pages 2+
scoreboard players set #exp_i mmt_const 0
execute if score #exp_i mmt_const < #saved_len mmt_const run function mmt:books/export_ms_loop

# Spawn the pre-filled book via macro
function mmt:books/give_prefilled_book with storage mmt:temp export

tellraw @s [{"text":"<Extra Life MMT> ","color":"aqua"},{"text":"Here's your saved Milestone Book! Edit any page, hold it in your main hand, and click ","color":"white"},{"text":"[Save Book]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"/trigger mmt_admin set 2"}},{"text":" to update your Goals and Milestones.","color":"white"}]
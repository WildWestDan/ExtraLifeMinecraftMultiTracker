scoreboard players set #has_saved elmulti_const 0
$execute unless data storage elmulti:players p$(id){campaign_goal:"Not Set"} run scoreboard players set #has_saved elmulti_const 1
$execute store result score #saved_len elmulti_const run data get storage elmulti:players p$(id).milestones
execute if score #saved_len elmulti_const matches 1.. run scoreboard players set #has_saved elmulti_const 1
execute if score #has_saved elmulti_const matches 0 run return 0

# Build Page 1 from campaign_goal & stretch_goal
data modify storage elmulti:temp export.pages set value []
$data modify storage elmulti:temp export.cg set from storage elmulti:players p$(id).campaign_goal
$data modify storage elmulti:temp export.sg set from storage elmulti:players p$(id).stretch_goal
$execute if data storage elmulti:players p$(id){stretch_goal:"Not Set"} run data modify storage elmulti:temp export.sg set value ""

function elmulti:books/build_page1 with storage elmulti:temp export

# Loop through saved milestones to build Pages 2+
scoreboard players set #exp_i elmulti_const 0
execute if score #exp_i elmulti_const < #saved_len elmulti_const run function elmulti:books/export_ms_loop

# Spawn the pre-filled book via macro
function elmulti:books/give_prefilled_book with storage elmulti:temp export

tellraw @s [{"text":"<Extra Life Tracker> ","color":"aqua"},{"text":"Given your saved Milestone Book! Edit any page, hold it, and click ","color":"white"},{"text":"[Save Book]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"/trigger elmulti_book set 2"}},{"text":" to update.","color":"white"}]
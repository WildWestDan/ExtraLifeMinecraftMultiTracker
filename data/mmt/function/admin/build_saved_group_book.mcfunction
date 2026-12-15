# Build Page 1 from saved group campaign_goal & stretch_goal
data modify storage mmt:temp export.pages set value []
data modify storage mmt:temp export.cg set from storage mmt:global data.campaign_goal
data modify storage mmt:temp export.sg set from storage mmt:global data.stretch_goal
execute if data storage mmt:global data{stretch_goal:"Not Set"} run data modify storage mmt:temp export.sg set value ""

function mmt:books/build_page1 with storage mmt:temp export

# Loop through saved group milestones to build Pages 2+
scoreboard players set #exp_i mmt_const 0
execute if score #exp_i mmt_const < #saved_len mmt_const run function mmt:admin/export_group_ms_loop

# Spawn the pre-filled Group Book
function mmt:admin/give_prefilled_group_book with storage mmt:temp export

tellraw @s [{"text":"<Extra Life MMT> ","color":"aqua"},{"text":"Here's your saved Group Milestone Book! Edit any page, hold it in your main hand, and click ","color":"white"},{"text":"[Save Group Book]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"/trigger mmt_admin set 2"}},{"text":" to update Group Goals and Milestones.","color":"white"}]
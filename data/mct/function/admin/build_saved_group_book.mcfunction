# Build Page 1 from saved group campaign_goal & stretch_goal
data modify storage mct:temp export.pages set value []
data modify storage mct:temp export.cg set from storage mct:global data.campaign_goal
data modify storage mct:temp export.sg set from storage mct:global data.stretch_goal
execute if data storage mct:global data{stretch_goal:"Not Set"} run data modify storage mct:temp export.sg set value ""

function mct:books/build_page1 with storage mct:temp export

# Loop through saved group milestones to build Pages 2+
scoreboard players set #exp_i mct_const 0
execute if score #exp_i mct_const < #saved_len mct_const run function mct:admin/export_group_ms_loop

# Spawn the pre-filled Group Book
function mct:admin/give_prefilled_group_book with storage mct:temp export

tellraw @s [{"text":"<MCT> ","color":"aqua"},{"text":"Here's your saved Group Milestone Book! Edit any page, hold it in your main hand, and click ","color":"white"},{"text":"[Save Group Book]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"trigger mct_admin set 2"}},{"text":" to update Group Goals and Milestones.","color":"white"}]
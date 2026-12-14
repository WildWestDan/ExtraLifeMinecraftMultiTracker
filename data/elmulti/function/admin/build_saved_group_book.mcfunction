# Build Page 1 from saved group campaign_goal & stretch_goal
data modify storage elmulti:temp export.pages set value []
data modify storage elmulti:temp export.cg set from storage elmulti:global data.campaign_goal
data modify storage elmulti:temp export.sg set from storage elmulti:global data.stretch_goal
execute if data storage elmulti:global data{stretch_goal:"Not Set"} run data modify storage elmulti:temp export.sg set value ""

function elmulti:books/build_page1 with storage elmulti:temp export

# Loop through saved group milestones to build Pages 2+
scoreboard players set #exp_i elmulti_const 0
execute if score #exp_i elmulti_const < #saved_len elmulti_const run function elmulti:admin/export_group_ms_loop

# Spawn the pre-filled Group Book
function elmulti:admin/give_prefilled_group_book with storage elmulti:temp export

tellraw @s [{"text":"<Extra Life Tracker> ","color":"aqua"},{"text":"Given your saved Group Milestone Book! Edit any page, hold it, and click ","color":"white"},{"text":"[Save Group Book]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"/trigger elmulti_admin set 2"}},{"text":" to update.","color":"white"}]
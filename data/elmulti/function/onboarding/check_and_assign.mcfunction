# Check if #slot_$(id) is already taken (matches 1)
$execute if score #slot_$(id) elmulti_slots matches 1 run tellraw @s [{"text":"[EL Multi-Tracker] ","color":"red"},{"text":"That team color is already taken! ","color":"white"},{"text":"[Please Choose Another]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"/trigger elmulti"}}]
$execute if score #slot_$(id) elmulti_slots matches 1 run return 0

# Claim the slot
$scoreboard players set #slot_$(id) elmulti_slots 1
$scoreboard players set @s elmulti_player $(id)
tag @s add elmulti_active
tag @s remove elmulti_global_view

# Join team and initialize personal storage entry
$team join elmulti_p$(id) @s
$data modify storage elmulti:players p$(id) set value {cents: 0, goal_mode: "campaign", campaign_goal: "Not Set", stretch_goal: "Not Set", milestones: []}

# Refresh personal display & give template book
function elmulti:donos/update_personal_display
function elmulti:books/give_template

$tellraw @s [{"text":"[EL Multi-Tracker] ","color":"aqua"},{"text":"You claimed the ","color":"white"},{"text":"$(label) Team","color":"$(color)"},{"text":" tracker! Edit your Milestone Book and click ","color":"white"},{"text":"[Save Book]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"/trigger elmulti_book set 2"}},{"text":" when ready.","color":"white"}]
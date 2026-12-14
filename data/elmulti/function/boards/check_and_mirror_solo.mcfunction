$execute unless score #slot_$(id) elmulti_slots matches 1 run return 0

# Copy solo player's milestones & goal into global storage and render onto elmulti_global
$data modify storage elmulti:global data.milestones set from storage elmulti:players p$(id).milestones
$data modify storage elmulti:global data.campaign_goal set from storage elmulti:players p$(id).campaign_goal
$data modify storage elmulti:global data.stretch_goal set from storage elmulti:players p$(id).stretch_goal
$data modify storage elmulti:global data.goal_mode set from storage elmulti:players p$(id).goal_mode

# Render active milestones onto elmulti_global
scoreboard players set @s elmulti_admin 200
function elmulti:admin/select_group_milestone
scoreboard players reset @s elmulti_admin
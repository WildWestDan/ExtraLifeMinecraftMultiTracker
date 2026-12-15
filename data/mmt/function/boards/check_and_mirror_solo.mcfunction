$execute unless score #slot_$(id) mmt_slots matches 1 run return 0

# Copy solo player's milestones & goal into global storage and render onto mmt_global
$data modify storage mmt:global data.milestones set from storage mmt:players p$(id).milestones
$data modify storage mmt:global data.campaign_goal set from storage mmt:players p$(id).campaign_goal
$data modify storage mmt:global data.stretch_goal set from storage mmt:players p$(id).stretch_goal
$data modify storage mmt:global data.goal_mode set from storage mmt:players p$(id).goal_mode

# Render active milestones onto mmt_global
scoreboard players set @s mmt_admin 200
function mmt:admin/select_group_milestone
scoreboard players reset @s mmt_admin
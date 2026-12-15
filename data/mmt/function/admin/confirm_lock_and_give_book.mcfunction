scoreboard players set #group_locked mmt_const 1
scoreboard players set #is_group_mode mmt_const 1
scoreboard players set #hide_global mmt_const 0
scoreboard objectives setdisplay sidebar mmt_global

# Clear any previous solo-mirrored data so group milestones start clean
# Clear any previous solo-mirrored data so group milestones start clean
data modify storage mmt:global data set value {goal_mode: "campaign", campaign_goal: "Not Set", stretch_goal: "Not Set", milestones: []}
scoreboard players reset .Header mmt_global
scoreboard players reset .Line1 mmt_global
scoreboard players reset .Line2 mmt_global
scoreboard players reset .Line3 mmt_global
scoreboard players reset .Spacer2 mmt_global
scoreboard players reset .Goal mmt_global

# Refresh personal & group headers/totals
function mmt:donos/update_group_display
function mmt:boards/refresh_all_personal_totals

# Now run give_group_book (which sees #group_locked = 1 and gives the book)
function mmt:admin/give_group_book
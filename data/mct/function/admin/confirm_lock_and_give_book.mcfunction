scoreboard players set #group_locked mct_const 1
scoreboard players set #hide_global mct_const 0
scoreboard objectives setdisplay sidebar mct_global

# Clear any previous solo-mirrored data so group milestones start clean
data modify storage mct:global data set value {goal_mode: "campaign", campaign_goal: "Not Set", stretch_goal: "Not Set", milestones: []}
scoreboard players reset .Header mct_global
scoreboard players reset .Line1 mct_global
scoreboard players reset .Line2 mct_global
scoreboard players reset .Line3 mct_global
scoreboard players reset .Spacer2 mct_global
scoreboard players reset .Goal mct_global

# Refresh personal & group headers/totals
function mct:boards/sync_solo_mode

# Now run give_group_book (which sees #group_locked = 1 and gives the book)
function mct:admin/give_group_book
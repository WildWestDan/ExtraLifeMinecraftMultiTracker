scoreboard players set #group_locked elmulti_const 1
scoreboard players set #is_group_mode elmulti_const 1
scoreboard players set #hide_global elmulti_const 0
scoreboard objectives setdisplay sidebar elmulti_global

# Clear any previous solo-mirrored data so group milestones start clean
data modify storage elmulti:global data set value {goal_mode: "campaign", campaign_goal: "Not Set", stretch_goal: "Not Set", milestones: []}
scoreboard players display name .Header elmulti_global {"text":"GROUP MILESTONES","color":"gold"}
scoreboard players reset .Line1 elmulti_global
scoreboard players reset .Line2 elmulti_global
scoreboard players reset .Line3 elmulti_global
scoreboard players reset .Spacer2 elmulti_global
scoreboard players reset .Goal elmulti_global

# Refresh personal & group headers/totals
function elmulti:donos/update_group_display
function elmulti:boards/refresh_all_personal_totals

# Now run give_group_book (which sees #group_locked = 1 and gives the book)
function elmulti:admin/give_group_book
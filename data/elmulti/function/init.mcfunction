#Mark the player running this as an admin
tag @s add elmulti_admin

# Initialize Global Sidebar
scoreboard players display numberformat .GroupTotal elmulti_global blank
scoreboard players display numberformat .Spacer1 elmulti_global blank
scoreboard players display numberformat .Header elmulti_global blank
scoreboard players display numberformat .Line1 elmulti_global blank
scoreboard players display numberformat .Line2 elmulti_global blank
scoreboard players display numberformat .Line3 elmulti_global blank
scoreboard players display numberformat .Spacer2 elmulti_global blank
scoreboard players display numberformat .Goal elmulti_global blank

scoreboard players set .GroupTotal elmulti_global 100
scoreboard players set .Spacer1 elmulti_global 90
scoreboard players set .Header elmulti_global 80
scoreboard players set .Line1 elmulti_global 70
scoreboard players set .Line2 elmulti_global 60
scoreboard players set .Line3 elmulti_global 50
scoreboard players set .Spacer2 elmulti_global 20
scoreboard players set .Goal elmulti_global 10

scoreboard players display name .Spacer1 elmulti_global {"text":"-----------------------","color":"gray"}
scoreboard players display name .Header elmulti_global {"text":"GROUP MILESTONES","bold":true,"color":"gold"}
scoreboard players display name .Spacer2 elmulti_global {"text":"-----------------------","color":"gray"}
scoreboard players display name .Goal elmulti_global [{"text":"Group Goal: ","bold":true,"color":"aqua"},{"text":"Not Set","color":"gray"}]

# Initialize Totals
scoreboard players set #group_cents elmulti_const 0

# Initialize all 16 Personal Boards
function elmulti:boards/init_all_personal

# Initialize Group Board
data modify storage elmulti:global data set value {goal_mode: "campaign", campaign_goal: "Not Set", stretch_goal: "Not Set", milestones: []}

# Update Group Total display across Global + all 16 Personal Boards
function elmulti:donos/update_group_display

scoreboard players set #initialized elmulti_const 1
tellraw @a [{"text":"(EL Multi-Tracker) ","color":"aqua"},{"text":"Initialized and ready!","color":"green"}]
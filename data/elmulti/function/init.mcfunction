#Mark the player running this as an admin
tag @s add elmulti_admin
tag @s add elmulti_setup_pending
scoreboard players enable @s elmulti_admin

# Initialize Global Sidebar
scoreboard players display numberformat .GroupTotal elmulti_global blank
scoreboard players display numberformat .Spacer1 elmulti_global blank
scoreboard players display numberformat .Header elmulti_global blank

scoreboard players set .GroupTotal elmulti_global 100
scoreboard players set .Header elmulti_global 80
scoreboard players set .Goal elmulti_global 10

scoreboard players display name .Spacer1 elmulti_global {"text":"-----------------------","color":"gray"}
scoreboard players display name .Header elmulti_global {"text":"GROUP MILESTONES","bold":true,"color":"gold"}

scoreboard players reset .Line1 elmulti_global
scoreboard players reset .Line2 elmulti_global
scoreboard players reset .Line3 elmulti_global
scoreboard players reset .Spacer2 elmulti_global
scoreboard players reset .Goal elmulti_global

# Initialize Totals
scoreboard players set #group_cents elmulti_const 0

# Initialize all 16 Personal Boards
function elmulti:boards/init_all_personal

# Initialize Group Board
data modify storage elmulti:global data set value {goal_mode: "campaign", campaign_goal: "Not Set", stretch_goal: "Not Set", milestones: []}

scoreboard players set #group_locked elmulti_const 0
scoreboard players set #prev_active_count elmulti_const 0

# Check for Solo Player before display update
function elmulti:boards/sync_solo_mode

# Update Group Total display across Global + all 16 Personal Boards
function elmulti:donos/update_group_display

scoreboard players set #initialized elmulti_const 1
tellraw @a [{"text":"<Extra Life Tracker> ","color":"aqua"},{"text":"Initialized and ready!","color":"green"}]
tellraw @a {"text":"-----------------------------------","color":"gray"}

tellraw @s [{"text":"<Extra Life Tracker> ","color":"aqua"},{"text":"How are you planning to use the tracker?","color":"white"}]
tellraw @s [{"text":"[Solo Fundraiser]","color":"green","bold":true,"hover_event":{"action":"show_text","value":[{"text":"Best for single-player worlds or 1 fundraiser on a server.\n","color":"white"},{"text":"Lets you pick a color and track your own personal total and milestones.","color":"gray"}]},"click_event":{"action":"run_command","command":"/trigger elmulti_admin set 12"}},{"text":"  ","color":"white"}]
tellraw @s [{"text":"[Group Total Only]","color":"blue","bold":true,"hover_event":{"action":"show_text","value":[{"text":"Best when the whole server shares one combined fundraiser.\n","color":"white"},{"text":"Locks the tracker to Group Mode with no individual colors or Personal Milestone Displays.","color":"gray"}]},"click_event":{"action":"run_command","command":"/trigger elmulti_admin set 14"}}]
tellraw @s [{"text":"[Group & Individual Displays]","color":"gold","bold":true,"hover_event":{"action":"show_text","value":[{"text":"Best for multiple fundraisers on one server.\n","color":"white"},{"text":"Each fundraiser is assigned a unique color (up to 16) to see both the Group Total/Milestones Display and their own Personal Total/Milestones Display.","color":"gray"},{"text":"This will change their in-game name color above their head, in the tab menu, and in chat.","color":"red"}]},"click_event":{"action":"run_command","command":"/trigger elmulti_admin set 13"}}]
# Mark the player running this as an admin
tag @s add mct_grant_group_config
tag @s add mct_setup_pending
scoreboard players enable @s mct_admin

# Initialize Global Sidebar
scoreboard players display numberformat .GroupTotal mct_global blank
scoreboard players set .GroupTotal mct_global 100

scoreboard players reset .Spacer1 mct_global
scoreboard players reset .Header mct_global
scoreboard players reset .Line1 mct_global
scoreboard players reset .Line2 mct_global
scoreboard players reset .Line3 mct_global
scoreboard players reset .Spacer2 mct_global
scoreboard players reset .Goal mct_global

# Initialize Totals
scoreboard players set #group_cents mct_const 0

# Initialize all 16 Personal Boards
function mct:boards/init_all_personal

# Initialize Group Board
data modify storage mct:global data set value {goal_mode: "campaign", campaign_goal: "Not Set", stretch_goal: "Not Set", milestones: []}

scoreboard players set #group_locked mct_const 0
scoreboard players set #prev_active_count mct_const 0

# Check for Solo Player before display update
function mct:boards/sync_solo_mode

# Update Group Total display across Global + all 16 Personal Boards
function mct:donos/update_group_display

scoreboard players set #initialized mct_const 1
tellraw @a [{"text":"<MCT> ","color":"aqua"},{"text":"Initialized and ready!","color":"green"}]
tellraw @a {"text":"-----------------------------------","color":"gray"}

dialog show @s mct:init
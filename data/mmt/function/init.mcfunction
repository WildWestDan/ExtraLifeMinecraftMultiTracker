# Mark the player running this as an admin
tag @s add mmt_grant_group_config
tag @s add mmt_setup_pending
scoreboard players enable @s mmt_admin

# Initialize Global Sidebar
scoreboard players display numberformat .GroupTotal mmt_global blank
scoreboard players set .GroupTotal mmt_global 100

scoreboard players reset .Spacer1 mmt_global
scoreboard players reset .Header mmt_global
scoreboard players reset .Line1 mmt_global
scoreboard players reset .Line2 mmt_global
scoreboard players reset .Line3 mmt_global
scoreboard players reset .Spacer2 mmt_global
scoreboard players reset .Goal mmt_global

# Initialize Totals
scoreboard players set #group_cents mmt_const 0

# Initialize all 16 Personal Boards
function mmt:boards/init_all_personal

# Initialize Group Board
data modify storage mmt:global data set value {goal_mode: "campaign", campaign_goal: "Not Set", stretch_goal: "Not Set", milestones: []}

scoreboard players set #group_locked mmt_const 0
scoreboard players set #prev_active_count mmt_const 0

# Check for Solo Player before display update
function mmt:boards/sync_solo_mode

# Update Group Total display across Global + all 16 Personal Boards
function mmt:donos/update_group_display

scoreboard players set #initialized mmt_const 1
tellraw @a [{"text":"<Extra Life MMT> ","color":"aqua"},{"text":"Initialized and ready!","color":"green"}]
tellraw @a {"text":"-----------------------------------","color":"gray"}

dialog show @s mmt:init
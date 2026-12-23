# Check if #slot_$(id) is already taken (matches 1)
$execute if score #slot_$(id) mct_slots matches 1 run tellraw @s [{"text":"<MCT> ","color":"red"},{"text":"That color is already taken! ","color":"white"},{"text":"[Please Choose Another]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"trigger MCT set 2"}}]
$execute if score #slot_$(id) mct_slots matches 1 run return 0

# Claim the slot
$scoreboard players set #slot_$(id) mct_slots 1
$scoreboard players set @s mct_player $(id)
tag @s add mct_active
tag @s remove mct_global_view

# Set default on-server vs offline sync functionaity (off/opt-out)
execute unless score @s mct_server_optin matches 0..1 run scoreboard players set @s mct_server_optin 0

# Join team and initialize personal storage entry
$team join mct_p$(id) @s
$scoreboard objectives setdisplay sidebar.team.$(color) mct_p$(id)
$data modify storage mct:players p$(id) set value {cents: 0, server_cents: 0, goal_mode: "campaign", campaign_goal: "Not Set", stretch_goal: "Not Set", milestones: []}

# Check for Solo Player before display update
function mct:boards/sync_solo_mode

# Refresh personal display & confirm team
function mct:boards/sync_solo_mode
function mct:donos/update_personal_display
$tellraw @a [{"text":"<MCT> ","color":"aqua"},{"selector":"@s","color":"$(color)"},{"text":" has claimed the ","color":"white"},{"text":"$(label) Color!","color":"$(color)"}]

# Give template book (which prints the [Save Book] prompt)
function mct:books/give_template
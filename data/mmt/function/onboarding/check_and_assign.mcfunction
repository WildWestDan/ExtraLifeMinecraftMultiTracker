# Check if #slot_$(id) is already taken (matches 1)
$execute if score #slot_$(id) mmt_slots matches 1 run tellraw @s [{"text":"<Extra Life MMT> ","color":"red"},{"text":"That color is already taken! ","color":"white"},{"text":"[Please Choose Another]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"trigger mmt"}}]
$execute if score #slot_$(id) mmt_slots matches 1 run return 0

# Claim the slot
$scoreboard players set #slot_$(id) mmt_slots 1
$scoreboard players set @s mmt_player $(id)
tag @s add mmt_active
tag @s remove mmt_global_view

# Join team and initialize personal storage entry
$team join mmt_p$(id) @s
$scoreboard objectives setdisplay sidebar.team.$(color) mmt_p$(id)
$data modify storage mmt:players p$(id) set value {cents: 0, offline_cents: 0, elhc_enabled: 0, goal_mode: "campaign", campaign_goal: "Not Set", stretch_goal: "Not Set", milestones: []}

# Check for Solo Player before display update
function mmt:boards/sync_solo_mode

# Refresh personal display & confirm team
function mmt:boards/sync_solo_mode
function mmt:donos/update_personal_display
$tellraw @a [{"text":"<Extra Life MMT> ","color":"aqua"},{"selector":"@s","color":"$(color)"},{"text":" has claimed the ","color":"white"},{"text":"$(label) Color!","color":"$(color)"}]

# Give template book (which prints the [Save Book] prompt)
function mmt:books/give_template
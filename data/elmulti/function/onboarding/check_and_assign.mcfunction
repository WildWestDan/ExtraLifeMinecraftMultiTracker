# Check if #slot_$(id) is already taken (matches 1)
$execute if score #slot_$(id) elmulti_slots matches 1 run tellraw @s [{"text":"<Extra Life Tracker> ","color":"red"},{"text":"That color is already taken! ","color":"white"},{"text":"[Please Choose Another]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"/trigger elmulti"}}]
$execute if score #slot_$(id) elmulti_slots matches 1 run return 0

# Claim the slot
$scoreboard players set #slot_$(id) elmulti_slots 1
$scoreboard players set @s elmulti_player $(id)
tag @s add elmulti_active
tag @s remove elmulti_global_view

# Join team and initialize personal storage entry
$team join elmulti_p$(id) @s
$scoreboard objectives setdisplay sidebar.team.$(color) elmulti_p$(id)
$data modify storage elmulti:players p$(id) set value {cents: 0, goal_mode: "campaign", campaign_goal: "Not Set", stretch_goal: "Not Set", milestones: []}

# Check for Solo Player before display update
function elmulti:boards/sync_solo_mode

# Refresh personal display & confirm team
function elmulti:boards/sync_solo_mode
function elmulti:donos/update_personal_display
$tellraw @a [{"text":"<Extra Life Tracker> ","color":"aqua"},{"selector":"@s","color":"$(color)"},{"text":" has claimed the ","color":"white"},{"text":"$(label) Color!","color":"$(color)"}]

# Give template book (which prints the [Save Book] prompt)
function elmulti:books/give_template
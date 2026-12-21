$execute if data storage mct:players p$(id){goal_mode:"campaign"} run data modify storage mct:temp goal_fmt.label set value " - Campaign Goal"
$execute if data storage mct:players p$(id){goal_mode:"campaign"} run data modify storage mct:temp goal_fmt.val set from storage mct:players p$(id).campaign_goal

$execute if data storage mct:players p$(id){goal_mode:"stretch"} run data modify storage mct:temp goal_fmt.label set value " - Stretch Goal"
$execute if data storage mct:players p$(id){goal_mode:"stretch"} run data modify storage mct:temp goal_fmt.val set from storage mct:players p$(id).stretch_goal

$data modify storage mct:temp goal_fmt.id set value $(id)

# Hide .Goal and .Spacer2 if goal is empty or "Not Set"
$execute if data storage mct:temp goal_fmt{val:"Not Set"} run scoreboard players reset .Goal mct_p$(id)
$execute if data storage mct:temp goal_fmt{val:"Not Set"} run scoreboard players reset .Spacer2 mct_p$(id)
execute if data storage mct:temp goal_fmt{val:"Not Set"} run return 0

$execute if data storage mct:temp goal_fmt{val:""} run scoreboard players reset .Goal mct_p$(id)
$execute if data storage mct:temp goal_fmt{val:""} run scoreboard players reset .Spacer2 mct_p$(id)
execute if data storage mct:temp goal_fmt{val:""} run return 0

# Check how many milestones this player has saved
$execute store result score #ms_len mct_const run data get storage mct:players p$(id).milestones

# Show .Spacer2 ONLY if 1+ milestones exist; otherwise keep it hidden
$execute if score #ms_len mct_const matches 0 run scoreboard players reset .Spacer2 mct_p$(id)
$execute if score #ms_len mct_const matches 1.. run scoreboard players set .Spacer2 mct_p$(id) 20
$execute if score #ms_len mct_const matches 1.. run scoreboard players display numberformat .Spacer2 mct_p$(id) blank
$execute if score #ms_len mct_const matches 1.. run scoreboard players display name .Spacer2 mct_p$(id) {"text":"-----------------------","color":"gray"}

# Write .Goal
$scoreboard players set .Goal mct_p$(id) 10
function mct:boards/write_personal_goal with storage mct:temp goal_fmt

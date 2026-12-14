$execute if data storage elmulti:players p$(id){goal_mode:"campaign"} run data modify storage elmulti:temp goal_fmt.label set value "Campaign Goal: "
$execute if data storage elmulti:players p$(id){goal_mode:"campaign"} run data modify storage elmulti:temp goal_fmt.val set from storage elmulti:players p$(id).campaign_goal

$execute if data storage elmulti:players p$(id){goal_mode:"stretch"} run data modify storage elmulti:temp goal_fmt.label set value "Stretch Goal: "
$execute if data storage elmulti:players p$(id){goal_mode:"stretch"} run data modify storage elmulti:temp goal_fmt.val set from storage elmulti:players p$(id).stretch_goal

$data modify storage elmulti:temp goal_fmt.id set value $(id)

# Hide .Goal and .Spacer2 if goal is empty or "Not Set"
$execute if data storage elmulti:temp goal_fmt{val:"Not Set"} run scoreboard players reset .Goal elmulti_p$(id)
$execute if data storage elmulti:temp goal_fmt{val:"Not Set"} run scoreboard players reset .Spacer2 elmulti_p$(id)
execute if data storage elmulti:temp goal_fmt{val:"Not Set"} run return 0

$execute if data storage elmulti:temp goal_fmt{val:""} run scoreboard players reset .Goal elmulti_p$(id)
$execute if data storage elmulti:temp goal_fmt{val:""} run scoreboard players reset .Spacer2 elmulti_p$(id)
execute if data storage elmulti:temp goal_fmt{val:""} run return 0

# Otherwise restore .Spacer2 and write .Goal
$scoreboard players set .Spacer2 elmulti_p$(id) 20
$scoreboard players display numberformat .Spacer2 elmulti_p$(id) blank
$scoreboard players display name .Spacer2 elmulti_p$(id) {"text":"-----------------------","color":"gray"}

$scoreboard players set .Goal elmulti_p$(id) 10
function elmulti:boards/write_personal_goal with storage elmulti:temp goal_fmt
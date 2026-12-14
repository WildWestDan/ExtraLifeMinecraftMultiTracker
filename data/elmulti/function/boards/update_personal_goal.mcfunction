$execute if data storage elmulti:players p$(id){goal_mode:"campaign"} run data modify storage elmulti:temp goal_fmt.label set value "Campaign Goal: "
$execute if data storage elmulti:players p$(id){goal_mode:"campaign"} run data modify storage elmulti:temp goal_fmt.val set from storage elmulti:players p$(id).campaign_goal

$execute if data storage elmulti:players p$(id){goal_mode:"stretch"} run data modify storage elmulti:temp goal_fmt.label set value "Stretch Goal: "
$execute if data storage elmulti:players p$(id){goal_mode:"stretch"} run data modify storage elmulti:temp goal_fmt.val set from storage elmulti:players p$(id).stretch_goal

$data modify storage elmulti:temp goal_fmt.id set value $(id)
function elmulti:boards/write_personal_goal with storage elmulti:temp goal_fmt
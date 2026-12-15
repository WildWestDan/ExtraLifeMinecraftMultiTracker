$data modify storage mmt:players p$(id).campaign_goal set from storage mmt:temp split.line1
$data modify storage mmt:players p$(id).stretch_goal set from storage mmt:temp split.line2
$execute if data storage mmt:temp split{line2:""} run data modify storage mmt:players p$(id).stretch_goal set value "Not Set"
$execute if data storage mmt:temp split{line2:" "} run data modify storage mmt:players p$(id).stretch_goal set value "Not Set"

function mmt:boards/check_personal_dono_goal with storage mmt:temp book
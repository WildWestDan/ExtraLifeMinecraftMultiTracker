$data modify storage mct:players p$(id).campaign_goal set from storage mct:temp split.line1
$data modify storage mct:players p$(id).stretch_goal set from storage mct:temp split.line2
$execute if data storage mct:temp split{line2:""} run data modify storage mct:players p$(id).stretch_goal set value "Not Set"
$execute if data storage mct:temp split{line2:" "} run data modify storage mct:players p$(id).stretch_goal set value "Not Set"

function mct:boards/check_personal_dono_goal with storage mct:temp book
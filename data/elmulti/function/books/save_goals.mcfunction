$data modify storage elmulti:players p$(id).campaign_goal set from storage elmulti:temp split.line1
$data modify storage elmulti:players p$(id).stretch_goal set from storage elmulti:temp split.line2
$execute if data storage elmulti:temp split{line2:""} run data modify storage elmulti:players p$(id).stretch_goal set value "Not Set"
$execute if data storage elmulti:temp split{line2:" "} run data modify storage elmulti:players p$(id).stretch_goal set value "Not Set"
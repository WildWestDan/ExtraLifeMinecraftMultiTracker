# Skip blank pages
execute if data storage mct:temp split{line1:""} run return 0

data modify storage mct:temp entry set value {}
data modify storage mct:temp entry.amt set from storage mct:temp split.line1
data modify storage mct:temp entry.desc set from storage mct:temp split.line2

$data modify storage mct:players p$(id).milestones append from storage mct:temp entry
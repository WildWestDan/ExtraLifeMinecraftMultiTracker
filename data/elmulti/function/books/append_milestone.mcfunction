# Skip blank pages
execute if data storage elmulti:temp split{line1:""} run return 0

data modify storage elmulti:temp entry set value {}
data modify storage elmulti:temp entry.amt set from storage elmulti:temp split.line1
data modify storage elmulti:temp entry.desc set from storage elmulti:temp split.line2

$data modify storage elmulti:players p$(id).milestones append from storage elmulti:temp entry
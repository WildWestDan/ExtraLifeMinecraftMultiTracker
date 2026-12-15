# Skip blank pages
execute if data storage mmt:temp split{line1:""} run return 0

data modify storage mmt:temp entry set value {}
data modify storage mmt:temp entry.amt set from storage mmt:temp split.line1
data modify storage mmt:temp entry.desc set from storage mmt:temp split.line2

$data modify storage mmt:players p$(id).milestones append from storage mmt:temp entry
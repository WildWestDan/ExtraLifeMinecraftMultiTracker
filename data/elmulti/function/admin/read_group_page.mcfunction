data remove storage elmulti:temp split.raw
$data modify storage elmulti:temp split.raw set from storage elmulti:temp book.pages[$(p_idx)].raw
$execute unless data storage elmulti:temp split.raw run data modify storage elmulti:temp split.raw set from storage elmulti:temp book.pages[$(p_idx)]

function elmulti:books/split_newline
execute if data storage elmulti:temp split{line1:""} run return 0

data modify storage elmulti:temp entry set value {}
data modify storage elmulti:temp entry.amt set from storage elmulti:temp split.line1
data modify storage elmulti:temp entry.desc set from storage elmulti:temp split.line2
data modify storage elmulti:global data.milestones append from storage elmulti:temp entry
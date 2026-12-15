data remove storage mmt:temp split.raw
$data modify storage mmt:temp split.raw set from storage mmt:temp book.pages[$(p_idx)].raw
$execute unless data storage mmt:temp split.raw run data modify storage mmt:temp split.raw set from storage mmt:temp book.pages[$(p_idx)]

function mmt:books/split_newline
execute if data storage mmt:temp split{line1:""} run return 0

data modify storage mmt:temp entry set value {}
data modify storage mmt:temp entry.amt set from storage mmt:temp split.line1
data modify storage mmt:temp entry.desc set from storage mmt:temp split.line2
data modify storage mmt:global data.milestones append from storage mmt:temp entry
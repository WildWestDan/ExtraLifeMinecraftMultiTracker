data remove storage mct:temp split.raw
$data modify storage mct:temp split.raw set from storage mct:temp book.pages[$(p_idx)].raw
$execute unless data storage mct:temp split.raw run data modify storage mct:temp split.raw set from storage mct:temp book.pages[$(p_idx)]

function mct:books/split_newline
execute if data storage mct:temp split{line1:""} run return 0

data modify storage mct:temp entry set value {}
data modify storage mct:temp entry.amt set from storage mct:temp split.line1
data modify storage mct:temp entry.desc set from storage mct:temp split.line2
data modify storage mct:global data.milestones append from storage mct:temp entry
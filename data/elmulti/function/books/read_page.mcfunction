data remove storage elmulti:temp split.raw
$data modify storage elmulti:temp split.raw set from storage elmulti:temp book.pages[$(p_idx)].raw
$execute unless data storage elmulti:temp split.raw run data modify storage elmulti:temp split.raw set from storage elmulti:temp book.pages[$(p_idx)]

function elmulti:books/split_newline
function elmulti:books/append_milestone with storage elmulti:temp book
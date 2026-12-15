data remove storage mmt:temp split.raw
$data modify storage mmt:temp split.raw set from storage mmt:temp book.pages[$(p_idx)].raw
$execute unless data storage mmt:temp split.raw run data modify storage mmt:temp split.raw set from storage mmt:temp book.pages[$(p_idx)]

function mmt:books/split_newline
function mmt:books/append_milestone with storage mmt:temp book
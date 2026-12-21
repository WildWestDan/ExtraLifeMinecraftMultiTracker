data remove storage mct:temp split.raw
$data modify storage mct:temp split.raw set from storage mct:temp book.pages[$(p_idx)].raw
$execute unless data storage mct:temp split.raw run data modify storage mct:temp split.raw set from storage mct:temp book.pages[$(p_idx)]

function mct:books/split_newline
function mct:books/append_milestone with storage mct:temp book
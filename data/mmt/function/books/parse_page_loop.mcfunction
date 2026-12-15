execute store result storage mmt:temp book.p_idx int 1 run scoreboard players get #p_idx mmt_const
function mmt:books/read_page with storage mmt:temp book

scoreboard players add #p_idx mmt_const 1
execute if score #p_idx mmt_const < #page_count mmt_const run function mmt:books/parse_page_loop
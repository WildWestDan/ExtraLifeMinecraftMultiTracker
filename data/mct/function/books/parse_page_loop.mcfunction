execute store result storage mct:temp book.p_idx int 1 run scoreboard players get #p_idx mct_const
function mct:books/read_page with storage mct:temp book

scoreboard players add #p_idx mct_const 1
execute if score #p_idx mct_const < #page_count mct_const run function mct:books/parse_page_loop
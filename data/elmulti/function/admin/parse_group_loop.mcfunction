execute store result storage elmulti:temp book.p_idx int 1 run scoreboard players get #p_idx elmulti_const
function elmulti:admin/read_group_page with storage elmulti:temp book

scoreboard players add #p_idx elmulti_const 1
execute if score #p_idx elmulti_const < #page_count elmulti_const run function elmulti:admin/parse_group_loop
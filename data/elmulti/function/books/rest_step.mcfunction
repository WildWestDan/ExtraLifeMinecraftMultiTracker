execute store result storage elmulti:temp split.rstart int 1 run scoreboard players get #r_idx elmulti_const
scoreboard players add #r_idx elmulti_const 1
execute store result storage elmulti:temp split.rend int 1 run scoreboard players get #r_idx elmulti_const

function elmulti:books/extract_rest_char with storage elmulti:temp split

execute if data storage elmulti:temp split{rch:"\n"} run scoreboard players set #found_nl2 elmulti_const 1
execute if score #found_nl2 elmulti_const matches 1 run return 1

function elmulti:books/append_line2 with storage elmulti:temp split
execute if score #r_idx elmulti_const < #rest_len elmulti_const run function elmulti:books/rest_step
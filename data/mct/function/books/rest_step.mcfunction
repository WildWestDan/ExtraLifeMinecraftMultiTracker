execute store result storage mct:temp split.rstart int 1 run scoreboard players get #r_idx mct_const
scoreboard players add #r_idx mct_const 1
execute store result storage mct:temp split.rend int 1 run scoreboard players get #r_idx mct_const

function mct:books/extract_rest_char with storage mct:temp split

execute if data storage mct:temp split{rch:"\n"} run scoreboard players set #found_nl2 mct_const 1
execute if score #found_nl2 mct_const matches 1 run return 1

execute if data storage mct:temp split{rch:"\""} run data modify storage mct:temp split.rch set value "'"
execute if data storage mct:temp split{rch:"\\"} run data modify storage mct:temp split.rch set value "/"

function mct:books/append_line2 with storage mct:temp split
execute if score #r_idx mct_const < #rest_len mct_const run function mct:books/rest_step
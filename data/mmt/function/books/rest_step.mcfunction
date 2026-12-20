execute store result storage mmt:temp split.rstart int 1 run scoreboard players get #r_idx mmt_const
scoreboard players add #r_idx mmt_const 1
execute store result storage mmt:temp split.rend int 1 run scoreboard players get #r_idx mmt_const

function mmt:books/extract_rest_char with storage mmt:temp split

execute if data storage mmt:temp split{rch:"\n"} run scoreboard players set #found_nl2 mmt_const 1
execute if score #found_nl2 mmt_const matches 1 run return 1

execute if data storage mmt:temp split{rch:"\""} run data modify storage mmt:temp split.rch set value "'"
execute if data storage mmt:temp split{rch:"\\"} run data modify storage mmt:temp split.rch set value "/"

function mmt:books/append_line2 with storage mmt:temp split
execute if score #r_idx mmt_const < #rest_len mmt_const run function mmt:books/rest_step
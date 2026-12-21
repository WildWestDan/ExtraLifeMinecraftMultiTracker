execute store result storage mct:temp export.idx int 1 run scoreboard players get #exp_i mct_const
function mct:books/fetch_ms_for_export with storage mct:temp export

scoreboard players add #exp_i mct_const 1
execute if score #exp_i mct_const < #saved_len mct_const run function mct:books/export_ms_loop
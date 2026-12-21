execute store result storage mct:temp export.idx int 1 run scoreboard players get #exp_i mct_const
function mct:admin/fetch_group_ms_for_export with storage mct:temp export

scoreboard players add #exp_i mct_const 1
execute if score #exp_i mct_const < #saved_len mct_const run function mct:admin/export_group_ms_loop
execute store result storage elmulti:temp export.idx int 1 run scoreboard players get #exp_i elmulti_const
function elmulti:admin/fetch_group_ms_for_export with storage elmulti:temp export

scoreboard players add #exp_i elmulti_const 1
execute if score #exp_i elmulti_const < #saved_len elmulti_const run function elmulti:admin/export_group_ms_loop
execute store result storage mmt:temp export.idx int 1 run scoreboard players get #exp_i mmt_const
function mmt:admin/fetch_group_ms_for_export with storage mmt:temp export

scoreboard players add #exp_i mmt_const 1
execute if score #exp_i mmt_const < #saved_len mmt_const run function mmt:admin/export_group_ms_loop
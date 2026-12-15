execute store result storage mmt:temp gms.idx int 1 run scoreboard players get #ms_i mmt_const

scoreboard players operation #ms_trig mmt_const = #ms_i mmt_const
scoreboard players add #ms_trig mmt_const 200
execute store result storage mmt:temp gms.trig int 1 run scoreboard players get #ms_trig mmt_const

scoreboard players operation #ms_num mmt_const = #ms_i mmt_const
scoreboard players add #ms_num mmt_const 1
execute store result storage mmt:temp gms.num int 1 run scoreboard players get #ms_num mmt_const

function mmt:admin/print_group_picker with storage mmt:temp gms

scoreboard players add #ms_i mmt_const 1
execute if score #ms_i mmt_const < #ms_len mmt_const run function mmt:admin/group_picker_loop
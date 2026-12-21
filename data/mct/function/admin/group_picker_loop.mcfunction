execute store result storage mct:temp gms.idx int 1 run scoreboard players get #ms_i mct_const

scoreboard players operation #ms_trig mct_const = #ms_i mct_const
scoreboard players add #ms_trig mct_const 200
execute store result storage mct:temp gms.trig int 1 run scoreboard players get #ms_trig mct_const

scoreboard players operation #ms_num mct_const = #ms_i mct_const
scoreboard players add #ms_num mct_const 1
execute store result storage mct:temp gms.num int 1 run scoreboard players get #ms_num mct_const

function mct:admin/print_group_picker with storage mct:temp gms

scoreboard players add #ms_i mct_const 1
execute if score #ms_i mct_const < #ms_len mct_const run function mct:admin/group_picker_loop
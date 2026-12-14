execute store result storage elmulti:temp gms.idx int 1 run scoreboard players get #ms_i elmulti_const

scoreboard players operation #ms_trig elmulti_const = #ms_i elmulti_const
scoreboard players add #ms_trig elmulti_const 200
execute store result storage elmulti:temp gms.trig int 1 run scoreboard players get #ms_trig elmulti_const

scoreboard players operation #ms_num elmulti_const = #ms_i elmulti_const
scoreboard players add #ms_num elmulti_const 1
execute store result storage elmulti:temp gms.num int 1 run scoreboard players get #ms_num elmulti_const

function elmulti:admin/print_group_picker with storage elmulti:temp gms

scoreboard players add #ms_i elmulti_const 1
execute if score #ms_i elmulti_const < #ms_len elmulti_const run function elmulti:admin/group_picker_loop
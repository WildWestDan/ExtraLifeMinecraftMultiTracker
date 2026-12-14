execute store result storage elmulti:temp ms.idx int 1 run scoreboard players get #ms_i elmulti_const

# Trigger value is idx + 2 (so index 0 = trigger 2)
scoreboard players operation #ms_trig elmulti_const = #ms_i elmulti_const
scoreboard players add #ms_trig elmulti_const 2
execute store result storage elmulti:temp ms.trig int 1 run scoreboard players get #ms_trig elmulti_const

# Display number is idx + 1
scoreboard players operation #ms_num elmulti_const = #ms_i elmulti_const
scoreboard players add #ms_num elmulti_const 1
execute store result storage elmulti:temp ms.num int 1 run scoreboard players get #ms_num elmulti_const

function elmulti:milestones/print_picker_line with storage elmulti:temp ms

scoreboard players add #ms_i elmulti_const 1
execute if score #ms_i elmulti_const < #ms_len elmulti_const run function elmulti:milestones/picker_loop
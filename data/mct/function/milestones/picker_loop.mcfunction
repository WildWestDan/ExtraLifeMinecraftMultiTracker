execute store result storage mct:temp ms.idx int 1 run scoreboard players get #ms_i mct_const

# Trigger value is idx + 2 (so index 0 = trigger 2)
scoreboard players operation #ms_trig mct_const = #ms_i mct_const
scoreboard players add #ms_trig mct_const 2
execute store result storage mct:temp ms.trig int 1 run scoreboard players get #ms_trig mct_const

# Display number is idx + 1
scoreboard players operation #ms_num mct_const = #ms_i mct_const
scoreboard players add #ms_num mct_const 1
execute store result storage mct:temp ms.num int 1 run scoreboard players get #ms_num mct_const

function mct:milestones/print_picker_line with storage mct:temp ms

scoreboard players add #ms_i mct_const 1
execute if score #ms_i mct_const < #ms_len mct_const run function mct:milestones/picker_loop
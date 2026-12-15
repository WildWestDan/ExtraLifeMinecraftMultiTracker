execute store result storage mmt:temp ms.idx int 1 run scoreboard players get #ms_i mmt_const

# Trigger value is idx + 2 (so index 0 = trigger 2)
scoreboard players operation #ms_trig mmt_const = #ms_i mmt_const
scoreboard players add #ms_trig mmt_const 2
execute store result storage mmt:temp ms.trig int 1 run scoreboard players get #ms_trig mmt_const

# Display number is idx + 1
scoreboard players operation #ms_num mmt_const = #ms_i mmt_const
scoreboard players add #ms_num mmt_const 1
execute store result storage mmt:temp ms.num int 1 run scoreboard players get #ms_num mmt_const

function mmt:milestones/print_picker_line with storage mmt:temp ms

scoreboard players add #ms_i mmt_const 1
execute if score #ms_i mmt_const < #ms_len mmt_const run function mmt:milestones/picker_loop
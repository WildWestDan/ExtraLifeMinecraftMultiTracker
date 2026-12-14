execute store result storage elmulti:temp board.idx int 1 run scoreboard players get #b_idx elmulti_const
function elmulti:boards/setup_single_board with storage elmulti:temp board

scoreboard players add #b_idx elmulti_const 1
execute if score #b_idx elmulti_const matches ..15 run function elmulti:boards/init_personal_loop
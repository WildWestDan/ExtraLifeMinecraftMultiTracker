execute store result storage mct:temp board.idx int 1 run scoreboard players get #b_idx mct_const
function mct:boards/setup_single_board with storage mct:temp board

scoreboard players add #b_idx mct_const 1
execute if score #b_idx mct_const matches ..15 run function mct:boards/init_personal_loop
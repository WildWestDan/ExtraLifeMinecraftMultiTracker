execute store result storage mmt:temp board.idx int 1 run scoreboard players get #b_idx mmt_const
function mmt:boards/setup_single_board with storage mmt:temp board

scoreboard players add #b_idx mmt_const 1
execute if score #b_idx mmt_const matches ..15 run function mmt:boards/init_personal_loop
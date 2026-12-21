execute store result storage mct:temp gd.idx int 1 run scoreboard players get #g_idx mct_const
function mct:donos/fetch_board_for_group with storage mct:temp gd

scoreboard players add #g_idx mct_const 1
execute if score #g_idx mct_const matches ..15 run function mct:donos/group_board_loop
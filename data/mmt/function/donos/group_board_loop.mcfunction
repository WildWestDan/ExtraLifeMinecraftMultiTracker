execute store result storage mmt:temp gd.idx int 1 run scoreboard players get #g_idx mmt_const
function mmt:donos/fetch_board_for_group with storage mmt:temp gd

scoreboard players add #g_idx mmt_const 1
execute if score #g_idx mmt_const matches ..15 run function mmt:donos/group_board_loop
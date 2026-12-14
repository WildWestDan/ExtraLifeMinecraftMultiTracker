execute store result storage elmulti:temp gd.idx int 1 run scoreboard players get #g_idx elmulti_const
function elmulti:donos/fetch_board_for_group with storage elmulti:temp gd

scoreboard players add #g_idx elmulti_const 1
execute if score #g_idx elmulti_const matches ..15 run function elmulti:donos/group_board_loop
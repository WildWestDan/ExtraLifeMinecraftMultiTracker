scoreboard players operation #g_dol mct_const = #group_cents mct_const
scoreboard players operation #g_cnt mct_const = #group_cents mct_const
scoreboard players operation #g_dol mct_const /= #100 mct_const
scoreboard players operation #g_cnt mct_const %= #100 mct_const

execute store result storage mct:temp gd.dol int 1 run scoreboard players get #g_dol mct_const
execute store result storage mct:temp gd.cnt int 1 run scoreboard players get #g_cnt mct_const
data modify storage mct:temp gd.pad set value ""
execute if score #g_cnt mct_const matches 0..9 run data modify storage mct:temp gd.pad set value "0"

# Write to Global Board
function mct:donos/write_global_line with storage mct:temp gd

# Loop through all 16 Personal Boards
scoreboard players set #g_idx mct_const 0
function mct:donos/group_board_loop
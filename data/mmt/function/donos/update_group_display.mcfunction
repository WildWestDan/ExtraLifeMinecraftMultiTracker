scoreboard players operation #g_dol mmt_const = #group_cents mmt_const
scoreboard players operation #g_cnt mmt_const = #group_cents mmt_const
scoreboard players operation #g_dol mmt_const /= #100 mmt_const
scoreboard players operation #g_cnt mmt_const %= #100 mmt_const

execute store result storage mmt:temp gd.dol int 1 run scoreboard players get #g_dol mmt_const
execute store result storage mmt:temp gd.cnt int 1 run scoreboard players get #g_cnt mmt_const
data modify storage mmt:temp gd.pad set value ""
execute if score #g_cnt mmt_const matches 0..9 run data modify storage mmt:temp gd.pad set value "0"

# Write to Global Board
function mmt:donos/write_global_line with storage mmt:temp gd

# Loop through all 16 Personal Boards
scoreboard players set #g_idx mmt_const 0
function mmt:donos/group_board_loop
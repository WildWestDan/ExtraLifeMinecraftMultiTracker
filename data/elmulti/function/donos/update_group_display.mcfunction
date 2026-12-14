scoreboard players operation #g_dol elmulti_const = #group_cents elmulti_const
scoreboard players operation #g_cnt elmulti_const = #group_cents elmulti_const
scoreboard players operation #g_dol elmulti_const /= #100 elmulti_const
scoreboard players operation #g_cnt elmulti_const %= #100 elmulti_const

execute store result storage elmulti:temp gd.dol int 1 run scoreboard players get #g_dol elmulti_const
execute store result storage elmulti:temp gd.cnt int 1 run scoreboard players get #g_cnt elmulti_const
data modify storage elmulti:temp gd.pad set value ""
execute if score #g_cnt elmulti_const matches 0..9 run data modify storage elmulti:temp gd.pad set value "0"

# Write to Global Board
function elmulti:donos/write_global_line with storage elmulti:temp gd

# Loop through all 16 Personal Boards
scoreboard players set #g_idx elmulti_const 0
function elmulti:donos/group_board_loop
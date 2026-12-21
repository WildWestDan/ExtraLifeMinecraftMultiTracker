scoreboard players operation #u_dol mct_const = #undo_amt mct_const
scoreboard players operation #u_cnt mct_const = #undo_amt mct_const
scoreboard players operation #u_dol mct_const /= #100 mct_const
scoreboard players operation #u_cnt mct_const %= #100 mct_const
execute store result storage mct:temp undo.dol int 1 run scoreboard players get #u_dol mct_const
execute store result storage mct:temp undo.cnt int 1 run scoreboard players get #u_cnt mct_const
data modify storage mct:temp undo.pad set value ""
execute if score #u_cnt mct_const matches 0..9 run data modify storage mct:temp undo.pad set value "0"
scoreboard players operation #u_dol mmt_const = #undo_amt mmt_const
scoreboard players operation #u_cnt mmt_const = #undo_amt mmt_const
scoreboard players operation #u_dol mmt_const /= #100 mmt_const
scoreboard players operation #u_cnt mmt_const %= #100 mmt_const
execute store result storage mmt:temp undo.dol int 1 run scoreboard players get #u_dol mmt_const
execute store result storage mmt:temp undo.cnt int 1 run scoreboard players get #u_cnt mmt_const
data modify storage mmt:temp undo.pad set value ""
execute if score #u_cnt mmt_const matches 0..9 run data modify storage mmt:temp undo.pad set value "0"
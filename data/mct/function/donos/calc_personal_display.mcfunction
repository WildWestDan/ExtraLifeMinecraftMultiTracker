$execute store result score #p_cents mct_const run data get storage mct:players p$(id).cents
scoreboard players operation #p_dol mct_const = #p_cents mct_const
scoreboard players operation #p_cnt mct_const = #p_cents mct_const
scoreboard players operation #p_dol mct_const /= #100 mct_const
scoreboard players operation #p_cnt mct_const %= #100 mct_const

execute store result storage mct:temp pd.dol int 1 run scoreboard players get #p_dol mct_const
execute store result storage mct:temp pd.cnt int 1 run scoreboard players get #p_cnt mct_const
data modify storage mct:temp pd.pad set value ""
execute if score #p_cnt mct_const matches 0..9 run data modify storage mct:temp pd.pad set value "0"

function mct:donos/write_personal_display with storage mct:temp pd
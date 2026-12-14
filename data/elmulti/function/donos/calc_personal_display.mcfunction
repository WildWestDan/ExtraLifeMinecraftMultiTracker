$execute store result score #p_cents elmulti_const run data get storage elmulti:players p$(id).cents
scoreboard players operation #p_dol elmulti_const = #p_cents elmulti_const
scoreboard players operation #p_cnt elmulti_const = #p_cents elmulti_const
scoreboard players operation #p_dol elmulti_const /= #100 elmulti_const
scoreboard players operation #p_cnt elmulti_const %= #100 elmulti_const

execute store result storage elmulti:temp pd.dol int 1 run scoreboard players get #p_dol elmulti_const
execute store result storage elmulti:temp pd.cnt int 1 run scoreboard players get #p_cnt elmulti_const
data modify storage elmulti:temp pd.pad set value ""
execute if score #p_cnt elmulti_const matches 0..9 run data modify storage elmulti:temp pd.pad set value "0"

function elmulti:donos/write_personal_display with storage elmulti:temp pd
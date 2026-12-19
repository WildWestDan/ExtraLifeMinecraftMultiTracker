$execute store result score #p_cents mmt_const run data get storage mmt:players p$(id).cents
$execute store result score #offline_cents mmt_const run data get storage mmt:players p$(id).offline_cents
scoreboard players operation #p_dol mmt_const = #p_cents mmt_const
scoreboard players operation #p_cnt mmt_const = #p_cents mmt_const
scoreboard players operation #p_dol mmt_const /= #100 mmt_const
scoreboard players operation #p_cnt mmt_const %= #100 mmt_const

scoreboard players operation #elhc_cents mmt_const = #p_cents mmt_const
scoreboard players operation #elhc_cents mmt_const += #offline_cents mmt_const
scoreboard players operation #elhc_dol mmt_const = #elhc_cents mmt_const
scoreboard players operation #elhc_cnt mmt_const = #elhc_cents mmt_const
scoreboard players operation #elhc_dol mmt_const /= #100 mmt_const
scoreboard players operation #elhc_cnt mmt_const %= #100 mmt_const

execute store result storage mmt:temp pd.dol int 1 run scoreboard players get #p_dol mmt_const
execute store result storage mmt:temp pd.cnt int 1 run scoreboard players get #p_cnt mmt_const
execute store result storage mmt:temp pd.elhc_dol int 1 run scoreboard players get #elhc_dol mmt_const
execute store result storage mmt:temp pd.elhc_cnt int 1 run scoreboard players get #elhc_cnt mmt_const
data modify storage mmt:temp pd.pad set value ""
execute if score #p_cnt mmt_const matches 0..9 run data modify storage mmt:temp pd.pad set value "0"
data modify storage mmt:temp pd.elhc_pad set value ""
execute if score #elhc_cnt mmt_const matches 0..9 run data modify storage mmt:temp pd.elhc_pad set value "0"

function mmt:donos/write_personal_display with storage mmt:temp pd
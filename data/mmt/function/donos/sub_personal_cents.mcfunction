$execute store result score #p_cents mmt_const run data get storage mmt:players p$(id).cents
$scoreboard players set #sub_amt mmt_const $(amt)
scoreboard players operation #p_cents mmt_const -= #sub_amt mmt_const
execute if score #p_cents mmt_const matches ..-1 run scoreboard players set #p_cents mmt_const 0
$execute store result storage mmt:players p$(id).cents int 1 run scoreboard players get #p_cents mmt_const
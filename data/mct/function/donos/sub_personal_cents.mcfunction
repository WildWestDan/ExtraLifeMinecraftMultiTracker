$execute store result score #p_cents mct_const run data get storage mct:players p$(id).cents
$scoreboard players set #sub_amt mct_const $(amt)
scoreboard players operation #p_cents mct_const -= #sub_amt mct_const
execute if score #p_cents mct_const matches ..-1 run scoreboard players set #p_cents mct_const 0
$execute store result storage mct:players p$(id).cents int 1 run scoreboard players get #p_cents mct_const
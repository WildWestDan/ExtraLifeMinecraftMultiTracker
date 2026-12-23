$execute store result score #s_cents mct_const run data get storage mct:players p$(id).server_cents
scoreboard players add #s_cents mct_const 0
$scoreboard players set #sub_amt mct_const $(amt)
scoreboard players operation #s_cents mct_const -= #sub_amt mct_const
execute if score #s_cents mct_const matches ..-1 run scoreboard players set #s_cents mct_const 0
$execute store result storage mct:players p$(id).server_cents int 1 run scoreboard players get #s_cents mct_const
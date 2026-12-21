$execute store result score #p_cents mct_const run data get storage mct:players p$(id).cents
scoreboard players add #p_cents mct_const 0
$scoreboard players set #add_amt mct_const $(amt)
scoreboard players operation #p_cents mct_const += #add_amt mct_const
$execute store result storage mct:players p$(id).cents int 1 run scoreboard players get #p_cents mct_const
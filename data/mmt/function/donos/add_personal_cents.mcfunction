$execute store result score #p_cents mmt_const run data get storage mmt:players p$(id).cents
scoreboard players add #p_cents mmt_const 0
$scoreboard players set #add_amt mmt_const $(amt)
scoreboard players operation #p_cents mmt_const += #add_amt mmt_const
$execute store result storage mmt:players p$(id).cents int 1 run scoreboard players get #p_cents mmt_const
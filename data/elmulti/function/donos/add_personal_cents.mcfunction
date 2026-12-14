$execute store result score #p_cents elmulti_const run data get storage elmulti:players p$(id).cents
scoreboard players add #p_cents elmulti_const 0
$scoreboard players set #add_amt elmulti_const $(amt)
scoreboard players operation #p_cents elmulti_const += #add_amt elmulti_const
$execute store result storage elmulti:players p$(id).cents int 1 run scoreboard players get #p_cents elmulti_const
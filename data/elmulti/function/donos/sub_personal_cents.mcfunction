$execute store result score #p_cents elmulti_const run data get storage elmulti:players p$(id).cents
$scoreboard players set #sub_amt elmulti_const $(amt)
scoreboard players operation #p_cents elmulti_const -= #sub_amt elmulti_const
execute if score #p_cents elmulti_const matches ..-1 run scoreboard players set #p_cents elmulti_const 0
$execute store result storage elmulti:players p$(id).cents int 1 run scoreboard players get #p_cents elmulti_const
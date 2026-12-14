execute store result score #rand_slot elmulti_const run random value 1..16
execute store result storage elmulti:temp roll.id int 1 run scoreboard players get #rand_slot elmulti_const
function elmulti:admin/check_roll_open with storage elmulti:temp roll

execute if score #found_open elmulti_const matches 0 run function elmulti:admin/roll_open_slot
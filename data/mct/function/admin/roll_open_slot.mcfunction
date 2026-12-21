execute store result score #rand_slot mct_const run random value 1..16
execute store result storage mct:temp roll.id int 1 run scoreboard players get #rand_slot mct_const
function mct:admin/check_roll_open with storage mct:temp roll

execute if score #found_open mct_const matches 0 run function mct:admin/roll_open_slot
execute store result score #rand_slot mmt_const run random value 1..16
execute store result storage mmt:temp roll.id int 1 run scoreboard players get #rand_slot mmt_const
function mmt:admin/check_roll_open with storage mmt:temp roll

execute if score #found_open mmt_const matches 0 run function mmt:admin/roll_open_slot
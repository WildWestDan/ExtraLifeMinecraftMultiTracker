# Grab everything after the first newline
$data modify storage elmulti:temp split.rest set string storage elmulti:temp split.raw $(end)
execute store result score #rest_len elmulti_const run data get storage elmulti:temp split.rest
scoreboard players set #r_idx elmulti_const 0
scoreboard players set #found_nl2 elmulti_const 0

execute if score #rest_len elmulti_const matches 1.. run function elmulti:books/rest_step
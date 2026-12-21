# Grab everything after the first newline
$data modify storage mct:temp split.rest set string storage mct:temp split.raw $(end)
execute store result score #rest_len mct_const run data get storage mct:temp split.rest
scoreboard players set #r_idx mct_const 0
scoreboard players set #found_nl2 mct_const 0

execute if score #rest_len mct_const matches 1.. run function mct:books/rest_step
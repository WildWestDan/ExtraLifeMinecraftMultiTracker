# Grab everything after the first newline
$data modify storage mmt:temp split.rest set string storage mmt:temp split.raw $(end)
execute store result score #rest_len mmt_const run data get storage mmt:temp split.rest
scoreboard players set #r_idx mmt_const 0
scoreboard players set #found_nl2 mmt_const 0

execute if score #rest_len mmt_const matches 1.. run function mmt:books/rest_step
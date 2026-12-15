data modify storage mmt:temp split.line1 set value ""
data modify storage mmt:temp split.line2 set value ""
execute store result score #str_len mmt_const run data get storage mmt:temp split.raw
scoreboard players set #char_idx mmt_const 0
scoreboard players set #found_nl mmt_const 0

execute if score #str_len mmt_const matches 1.. run function mmt:books/split_step
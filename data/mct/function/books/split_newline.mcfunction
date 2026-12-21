data modify storage mct:temp split.line1 set value ""
data modify storage mct:temp split.line2 set value ""
execute store result score #str_len mct_const run data get storage mct:temp split.raw
scoreboard players set #char_idx mct_const 0
scoreboard players set #found_nl mct_const 0

execute if score #str_len mct_const matches 1.. run function mct:books/split_step
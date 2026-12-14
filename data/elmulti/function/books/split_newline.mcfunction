data modify storage elmulti:temp split.line1 set value ""
data modify storage elmulti:temp split.line2 set value ""
execute store result score #str_len elmulti_const run data get storage elmulti:temp split.raw
scoreboard players set #char_idx elmulti_const 0
scoreboard players set #found_nl elmulti_const 0

execute if score #str_len elmulti_const matches 1.. run function elmulti:books/split_step
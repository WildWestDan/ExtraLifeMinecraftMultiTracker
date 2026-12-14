scoreboard players set #parsed_num elmulti_const 0
execute store result score #p_len elmulti_const run data get storage elmulti:temp num.raw
scoreboard players set #p_i elmulti_const 0

execute if score #p_len elmulti_const matches 1.. run function elmulti:milestones/parse_dollar_step
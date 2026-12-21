scoreboard players set #parsed_num mct_const 0
execute store result score #p_len mct_const run data get storage mct:temp num.raw
scoreboard players set #p_i mct_const 0

execute if score #p_len mct_const matches 1.. run function mct:milestones/parse_dollar_step
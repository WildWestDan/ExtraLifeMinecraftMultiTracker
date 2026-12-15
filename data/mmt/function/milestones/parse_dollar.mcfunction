scoreboard players set #parsed_num mmt_const 0
execute store result score #p_len mmt_const run data get storage mmt:temp num.raw
scoreboard players set #p_i mmt_const 0

execute if score #p_len mmt_const matches 1.. run function mmt:milestones/parse_dollar_step
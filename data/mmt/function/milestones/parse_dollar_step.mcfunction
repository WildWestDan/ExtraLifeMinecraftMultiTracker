execute store result storage mmt:temp num.start int 1 run scoreboard players get #p_i mmt_const
scoreboard players add #p_i mmt_const 1
execute store result storage mmt:temp num.end int 1 run scoreboard players get #p_i mmt_const

function mmt:milestones/extract_digit with storage mmt:temp num

# Stop at decimal point
execute if data storage mmt:temp num{ch:"."} run return 1

# Check if ch is a digit 0..9
scoreboard players set #is_digit mmt_const 0
execute if data storage mmt:temp num{ch:"0"} run scoreboard players set #is_digit mmt_const 1
execute if data storage mmt:temp num{ch:"1"} run scoreboard players set #is_digit mmt_const 1
execute if data storage mmt:temp num{ch:"2"} run scoreboard players set #is_digit mmt_const 1
execute if data storage mmt:temp num{ch:"3"} run scoreboard players set #is_digit mmt_const 1
execute if data storage mmt:temp num{ch:"4"} run scoreboard players set #is_digit mmt_const 1
execute if data storage mmt:temp num{ch:"5"} run scoreboard players set #is_digit mmt_const 1
execute if data storage mmt:temp num{ch:"6"} run scoreboard players set #is_digit mmt_const 1
execute if data storage mmt:temp num{ch:"7"} run scoreboard players set #is_digit mmt_const 1
execute if data storage mmt:temp num{ch:"8"} run scoreboard players set #is_digit mmt_const 1
execute if data storage mmt:temp num{ch:"9"} run scoreboard players set #is_digit mmt_const 1

execute if score #is_digit mmt_const matches 1 run function mmt:milestones/apply_digit with storage mmt:temp num
execute if score #p_i mmt_const < #p_len mmt_const run function mmt:milestones/parse_dollar_step

execute store result storage mct:temp num.start int 1 run scoreboard players get #p_i mct_const
scoreboard players add #p_i mct_const 1
execute store result storage mct:temp num.end int 1 run scoreboard players get #p_i mct_const

function mct:milestones/extract_digit with storage mct:temp num

# Stop at decimal point
execute if data storage mct:temp num{ch:"."} run return 1

# Check if ch is a digit 0..9
scoreboard players set #is_digit mct_const 0
execute if data storage mct:temp num{ch:"0"} run scoreboard players set #is_digit mct_const 1
execute if data storage mct:temp num{ch:"1"} run scoreboard players set #is_digit mct_const 1
execute if data storage mct:temp num{ch:"2"} run scoreboard players set #is_digit mct_const 1
execute if data storage mct:temp num{ch:"3"} run scoreboard players set #is_digit mct_const 1
execute if data storage mct:temp num{ch:"4"} run scoreboard players set #is_digit mct_const 1
execute if data storage mct:temp num{ch:"5"} run scoreboard players set #is_digit mct_const 1
execute if data storage mct:temp num{ch:"6"} run scoreboard players set #is_digit mct_const 1
execute if data storage mct:temp num{ch:"7"} run scoreboard players set #is_digit mct_const 1
execute if data storage mct:temp num{ch:"8"} run scoreboard players set #is_digit mct_const 1
execute if data storage mct:temp num{ch:"9"} run scoreboard players set #is_digit mct_const 1

execute if score #is_digit mct_const matches 1 run function mct:milestones/apply_digit with storage mct:temp num
execute if score #p_i mct_const < #p_len mct_const run function mct:milestones/parse_dollar_step

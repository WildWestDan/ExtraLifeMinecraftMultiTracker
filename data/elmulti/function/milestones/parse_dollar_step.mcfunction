execute store result storage elmulti:temp num.start int 1 run scoreboard players get #p_i elmulti_const
scoreboard players add #p_i elmulti_const 1
execute store result storage elmulti:temp num.end int 1 run scoreboard players get #p_i elmulti_const

function elmulti:milestones/extract_digit with storage elmulti:temp num

# Stop at decimal point
execute if data storage elmulti:temp num{ch:"."} run return 1

# Check if ch is a digit 0..9
scoreboard players set #is_digit elmulti_const 0
execute if data storage elmulti:temp num{ch:"0"} run scoreboard players set #is_digit elmulti_const 1
execute if data storage elmulti:temp num{ch:"1"} run scoreboard players set #is_digit elmulti_const 1
execute if data storage elmulti:temp num{ch:"2"} run scoreboard players set #is_digit elmulti_const 1
execute if data storage elmulti:temp num{ch:"3"} run scoreboard players set #is_digit elmulti_const 1
execute if data storage elmulti:temp num{ch:"4"} run scoreboard players set #is_digit elmulti_const 1
execute if data storage elmulti:temp num{ch:"5"} run scoreboard players set #is_digit elmulti_const 1
execute if data storage elmulti:temp num{ch:"6"} run scoreboard players set #is_digit elmulti_const 1
execute if data storage elmulti:temp num{ch:"7"} run scoreboard players set #is_digit elmulti_const 1
execute if data storage elmulti:temp num{ch:"8"} run scoreboard players set #is_digit elmulti_const 1
execute if data storage elmulti:temp num{ch:"9"} run scoreboard players set #is_digit elmulti_const 1

execute if score #is_digit elmulti_const matches 1 run function elmulti:milestones/apply_digit with storage elmulti:temp num
execute if score #p_i elmulti_const < #p_len elmulti_const run function elmulti:milestones/parse_dollar_step

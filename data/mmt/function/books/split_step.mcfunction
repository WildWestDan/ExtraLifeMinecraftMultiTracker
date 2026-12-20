# Extract 1 character at #char_idx
execute store result storage mmt:temp split.start int 1 run scoreboard players get #char_idx mmt_const
scoreboard players add #char_idx mmt_const 1
execute store result storage mmt:temp split.end int 1 run scoreboard players get #char_idx mmt_const

function mmt:books/extract_char with storage mmt:temp split

# If character is newline, mark found and grab the rest of the string as line2
execute if data storage mmt:temp split{ch:"\n"} run scoreboard players set #found_nl mmt_const 1
execute if score #found_nl mmt_const matches 1 run function mmt:books/grab_rest with storage mmt:temp split
execute if score #found_nl mmt_const matches 1 run return 1

# Swap characters that would break the text we build later
execute if data storage mmt:temp split{ch:"\""} run data modify storage mmt:temp split.ch set value "'"
execute if data storage mmt:temp split{ch:"\\"} run data modify storage mmt:temp split.ch set value "/"

# Otherwise append character to line1 and continue
function mmt:books/append_line1 with storage mmt:temp split
execute if score #char_idx mmt_const < #str_len mmt_const run function mmt:books/split_step
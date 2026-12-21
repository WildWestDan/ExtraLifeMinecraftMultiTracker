# Extract 1 character at #char_idx
execute store result storage mct:temp split.start int 1 run scoreboard players get #char_idx mct_const
scoreboard players add #char_idx mct_const 1
execute store result storage mct:temp split.end int 1 run scoreboard players get #char_idx mct_const

function mct:books/extract_char with storage mct:temp split

# If character is newline, mark found and grab the rest of the string as line2
execute if data storage mct:temp split{ch:"\n"} run scoreboard players set #found_nl mct_const 1
execute if score #found_nl mct_const matches 1 run function mct:books/grab_rest with storage mct:temp split
execute if score #found_nl mct_const matches 1 run return 1

# Swap characters that would break the text we build later
execute if data storage mct:temp split{ch:"\""} run data modify storage mct:temp split.ch set value "'"
execute if data storage mct:temp split{ch:"\\"} run data modify storage mct:temp split.ch set value "/"

# Otherwise append character to line1 and continue
function mct:books/append_line1 with storage mct:temp split
execute if score #char_idx mct_const < #str_len mct_const run function mct:books/split_step
# Extract 1 character at #char_idx
execute store result storage elmulti:temp split.start int 1 run scoreboard players get #char_idx elmulti_const
scoreboard players add #char_idx elmulti_const 1
execute store result storage elmulti:temp split.end int 1 run scoreboard players get #char_idx elmulti_const

function elmulti:books/extract_char with storage elmulti:temp split

# If character is newline, mark found and grab the rest of the string as line2
execute if data storage elmulti:temp split{ch:"\n"} run scoreboard players set #found_nl elmulti_const 1
execute if score #found_nl elmulti_const matches 1 run function elmulti:books/grab_rest with storage elmulti:temp split
execute if score #found_nl elmulti_const matches 1 run return 1

# Otherwise append character to line1 and continue
function elmulti:books/append_line1 with storage elmulti:temp split
execute if score #char_idx elmulti_const < #str_len elmulti_const run function elmulti:books/split_step
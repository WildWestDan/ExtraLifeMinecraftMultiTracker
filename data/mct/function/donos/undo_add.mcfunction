scoreboard players operation #undo_amt mct_const = @s mct_last_amt
scoreboard players operation @s mct_dono_remove = @s mct_last_amt
scoreboard players set #is_undo mct_const 1
function mct:donos/dono_remove
scoreboard players set #is_undo mct_const 0
scoreboard players reset @s mct_last_amt
function mct:donos/format_amt
function mct:donos/undo_add_msg with storage mct:temp undo
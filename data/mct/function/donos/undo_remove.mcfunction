scoreboard players set @s mct_dono_add 0
scoreboard players operation @s mct_dono_add -= @s mct_last_amt
scoreboard players operation #undo_amt mct_const = @s mct_dono_add
scoreboard players set #is_undo mct_const 1
function mct:donos/dono_add
scoreboard players set #is_undo mct_const 0
scoreboard players reset @s mct_last_amt
function mct:donos/format_amt
function mct:donos/undo_remove_msg with storage mct:temp undo
scoreboard players operation #undo_amt mmt_const = @s mmt_last_amt
scoreboard players operation @s mmt_dono_remove = @s mmt_last_amt
scoreboard players set #is_undo mmt_const 1
function mmt:donos/dono_remove
scoreboard players set #is_undo mmt_const 0
scoreboard players reset @s mmt_last_amt
function mmt:donos/format_amt
function mmt:donos/undo_add_msg with storage mmt:temp undo
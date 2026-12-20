scoreboard players set @s mmt_dono_add 0
scoreboard players operation @s mmt_dono_add -= @s mmt_last_amt
scoreboard players operation #undo_amt mmt_const = @s mmt_dono_add
scoreboard players set #is_undo mmt_const 1
function mmt:donos/dono_add
scoreboard players set #is_undo mmt_const 0
scoreboard players reset @s mmt_last_amt
function mmt:donos/format_amt
function mmt:donos/undo_remove_msg with storage mmt:temp undo
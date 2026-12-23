scoreboard players set @s mct_dono_add 0
scoreboard players operation @s mct_dono_add -= @s mct_last_amt
scoreboard players operation #undo_amt mct_const = @s mct_dono_add
scoreboard players set #is_undo mct_const 1
function mct:donos/dono_add
execute if score #dono_ok mct_const matches 0 run tellraw @s [{"text":"<MCT> ","color":"red"},{"text":"Undo was not applied.","color":"white"}]
execute if score #dono_ok mct_const matches 0 run return run scoreboard players set #is_undo mct_const 0
scoreboard players set #is_undo mct_const 0
scoreboard players reset @s mct_last_amt
function mct:donos/format_amt
function mct:donos/undo_remove_msg with storage mct:temp undo
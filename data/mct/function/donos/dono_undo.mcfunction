# Last change was an add -> take it back out
execute if score @s mct_last_amt matches 1.. run return run function mct:donos/undo_add
# Last change was a subtract -> put it back
execute if score @s mct_last_amt matches ..-1 run return run function mct:donos/undo_remove
# Nothing recorded
tellraw @s [{"text":"<MCT> ","color":"red"},{"text":"Nothing to undo.","color":"white"}]
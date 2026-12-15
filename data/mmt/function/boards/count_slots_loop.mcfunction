scoreboard players add #chk_i mmt_const 1
execute store result storage mmt:temp chk.id int 1 run scoreboard players get #chk_i mmt_const
function mmt:boards/check_slot_active with storage mmt:temp chk

execute if score #chk_i mmt_const matches ..15 run function mmt:boards/count_slots_loop
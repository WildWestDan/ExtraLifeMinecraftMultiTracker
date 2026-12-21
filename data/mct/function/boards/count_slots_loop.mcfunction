scoreboard players add #chk_i mct_const 1
execute store result storage mct:temp chk.id int 1 run scoreboard players get #chk_i mct_const
function mct:boards/check_slot_active with storage mct:temp chk

execute if score #chk_i mct_const matches ..15 run function mct:boards/count_slots_loop
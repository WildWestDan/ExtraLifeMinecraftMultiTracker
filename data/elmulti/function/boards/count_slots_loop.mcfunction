scoreboard players add #chk_i elmulti_const 1
execute store result storage elmulti:temp chk.id int 1 run scoreboard players get #chk_i elmulti_const
function elmulti:boards/check_slot_active with storage elmulti:temp chk

execute if score #chk_i elmulti_const matches ..15 run function elmulti:boards/count_slots_loop
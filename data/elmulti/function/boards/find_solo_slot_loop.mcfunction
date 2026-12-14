scoreboard players add #m_i elmulti_const 1
execute store result storage elmulti:temp solo.id int 1 run scoreboard players get #m_i elmulti_const
function elmulti:boards/check_and_mirror_solo with storage elmulti:temp solo

execute if score #m_i elmulti_const matches ..15 run function elmulti:boards/find_solo_slot_loop
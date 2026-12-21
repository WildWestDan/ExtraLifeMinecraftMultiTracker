scoreboard players add #m_i mct_const 1
execute store result storage mct:temp solo.id int 1 run scoreboard players get #m_i mct_const
function mct:boards/check_and_mirror_solo with storage mct:temp solo

execute if score #m_i mct_const matches ..15 run function mct:boards/find_solo_slot_loop
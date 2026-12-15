scoreboard players add #m_i mmt_const 1
execute store result storage mmt:temp solo.id int 1 run scoreboard players get #m_i mmt_const
function mmt:boards/check_and_mirror_solo with storage mmt:temp solo

execute if score #m_i mmt_const matches ..15 run function mmt:boards/find_solo_slot_loop
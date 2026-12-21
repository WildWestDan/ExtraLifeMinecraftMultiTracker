scoreboard players add #rf_i mct_const 1
execute store result storage mct:temp pd.id int 1 run scoreboard players get #rf_i mct_const
function mct:boards/refresh_if_active with storage mct:temp pd

execute if score #rf_i mct_const matches ..15 run function mct:boards/refresh_personal_loop
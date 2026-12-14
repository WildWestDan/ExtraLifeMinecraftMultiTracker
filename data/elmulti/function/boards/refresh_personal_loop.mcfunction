scoreboard players add #rf_i elmulti_const 1
execute store result storage elmulti:temp pd.id int 1 run scoreboard players get #rf_i elmulti_const
function elmulti:boards/refresh_if_active with storage elmulti:temp pd

execute if score #rf_i elmulti_const matches ..15 run function elmulti:boards/refresh_personal_loop
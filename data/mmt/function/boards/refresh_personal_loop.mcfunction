scoreboard players add #rf_i mmt_const 1
execute store result storage mmt:temp pd.id int 1 run scoreboard players get #rf_i mmt_const
function mmt:boards/refresh_if_active with storage mmt:temp pd

execute if score #rf_i mmt_const matches ..15 run function mmt:boards/refresh_personal_loop
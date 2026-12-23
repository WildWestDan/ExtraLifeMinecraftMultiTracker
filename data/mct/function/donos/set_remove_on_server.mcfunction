# set_remove_on_server.mcfunction
scoreboard players operation @s mct_dono_remove = @s mct_dono_remove_server
scoreboard players set #dono_location mct_const 1
function mct:donos/dono_remove
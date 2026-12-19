execute if entity @s[tag=!mmt_active] run tellraw @s [{"text":"<Extra Life MMT> ","color":"red"},{"text":"Claim a fundraiser color first.","color":"white"}]
execute if entity @s[tag=!mmt_active] run return 0

execute store result storage mmt:temp elhc.id int 1 run scoreboard players get @s mmt_player
execute store result storage mmt:temp elhc.amt int 1 run scoreboard players get @s mmt_elhc_offline_remove
function mmt:elhc/offline_remove_cents with storage mmt:temp elhc
function mmt:donos/update_personal_display

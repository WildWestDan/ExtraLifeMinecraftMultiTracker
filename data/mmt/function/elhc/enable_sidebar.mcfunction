execute if entity @s[tag=!mmt_active] run tellraw @s [{"text":"<Extra Life MMT> ","color":"red"},{"text":"Claim a fundraiser color first.","color":"white"}]
execute if entity @s[tag=!mmt_active] run return 0

execute store result storage mmt:temp elhc.id int 1 run scoreboard players get @s mmt_player
function mmt:elhc/set_enabled with storage mmt:temp elhc
tellraw @s [{"text":"<Extra Life MMT> ","color":"aqua"},{"text":"ELHC sidebar totals enabled.","color":"yellow"}]

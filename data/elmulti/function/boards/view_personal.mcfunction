execute unless entity @s[tag=elmulti_active] run tellraw @s [{"text":"Extra Life Tracker: ","color":"red"},{"text":"You haven't claimed a fundraiser color yet! Open ","color":"white"},{"text":"Config -> Choose Fundraiser Color","color":"aqua"},{"text":" first.","color":"white"}]
execute unless entity @s[tag=elmulti_active] run return 0

scoreboard players operation #v_idx elmulti_const = @s elmulti_player
scoreboard players remove #v_idx elmulti_const 1
execute store result storage elmulti:temp view.idx int 1 run scoreboard players get #v_idx elmulti_const

function elmulti:boards/fetch_view_color with storage elmulti:temp view
function elmulti:boards/apply_personal_sidebar with storage elmulti:temp view

tag @s remove elmulti_global_view
tellraw @s [{"text":"Extra Life Tracker: ","color":"aqua"},{"text":"Switched to your ","color":"white"},{"text":"Personal Display","color":"yellow"},{"text":".","color":"white"}]
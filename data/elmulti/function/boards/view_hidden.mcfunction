execute unless entity @s[tag=elmulti_active] run tellraw @s [{"text":"Extra Life Tracker: ","color":"red"},{"text":"Claim a fundraiser color first before hiding your display.","color":"white"}]
execute unless entity @s[tag=elmulti_active] run return 0

scoreboard players operation #v_idx elmulti_const = @s elmulti_player
scoreboard players remove #v_idx elmulti_const 1
execute store result storage elmulti:temp view.idx int 1 run scoreboard players get #v_idx elmulti_const

function elmulti:boards/fetch_view_color with storage elmulti:temp view
function elmulti:boards/apply_hidden_sidebar with storage elmulti:temp view

tellraw @s [{"text":"Extra Life Tracker: ","color":"aqua"},{"text":"Your sidebar display is now ","color":"white"},{"text":"hidden","color":"yellow"},{"text":". Click ","color":"white"},{"text":"Personal Display","color":"yellow"},{"text":" in the menu to show it again.","color":"white"}]
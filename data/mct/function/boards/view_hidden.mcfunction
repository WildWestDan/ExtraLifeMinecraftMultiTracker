# If Group-Only Mode is active (or Group Mode is locked and player has no personal color) -> hide global sidebar
execute unless entity @s[tag=mct_active] if score #group_locked mct_const matches 1 run scoreboard objectives setdisplay sidebar
execute unless entity @s[tag=mct_active] if score #group_locked mct_const matches 1 run tellraw @s [{"text":"<MCT> ","color":"aqua"},{"text":"The Display is now ","color":"white"},{"text":"hidden","color":"yellow"},{"text":" for all players on the server. Click ","color":"white"},{"text":"Global Display","color":"yellow"},{"text":" in the menu to show it again.","color":"white"}]
execute unless entity @s[tag=mct_active] if score #group_locked mct_const matches 1 run return 0

# Standard check when not in Group-Only Mode
execute unless entity @s[tag=mct_active] run tellraw @s [{"text":"<MCT> ","color":"red"},{"text":"Claim a fundraiser color first before hiding your display.","color":"white"}]
execute unless entity @s[tag=mct_active] run return 0

scoreboard players operation #v_idx mct_const = @s mct_player
scoreboard players remove #v_idx mct_const 1
execute store result storage mct:temp view.idx int 1 run scoreboard players get #v_idx mct_const

function mct:boards/fetch_view_color with storage mct:temp view
function mct:boards/apply_hidden_sidebar with storage mct:temp view

tag @s remove mct_global_view

tellraw @s [{"text":"<MCT> ","color":"aqua"},{"text":"Your Display is now ","color":"white"},{"text":"hidden","color":"yellow"},{"text":". Click ","color":"white"},{"click_event":{"action":"run_command","command":"trigger mct_view set 1"},"color":"gold","text":"[Personal Display]","bold":true},{"text":" in the menu to show it again.","color":"white"}]
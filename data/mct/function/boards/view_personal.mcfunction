# If Group-Only Mode is active (or Group Mode is locked and player has no personal color)
execute unless entity @s[tag=mct_active] if score #group_locked mct_const matches 1 run tellraw @s [{"text":"<MCT> ","color":"red"},{"text":"Group Mode active, there are no personal displays available.","color":"white"}]
execute unless entity @s[tag=mct_active] if score #group_locked mct_const matches 1 run return 0

# Standard check when not in Group-Only Mode
execute unless entity @s[tag=mct_active] run tellraw @s [{"text":"<MCT> ","color":"red"},{"text":"You haven't claimed a fundraiser color yet! Open ","color":"white"},{"text":"Config -> Choose Fundraiser Color","color":"aqua"},{"text":" first.","color":"white"}]
execute unless entity @s[tag=mct_active] run return 0

scoreboard players operation #v_idx mct_const = @s mct_player
scoreboard players remove #v_idx mct_const 1
execute store result storage mct:temp view.idx int 1 run scoreboard players get #v_idx mct_const

function mct:boards/fetch_view_color with storage mct:temp view
function mct:boards/apply_personal_sidebar with storage mct:temp view

tag @s remove mct_global_view
tellraw @s [{"text":"<MCT> ","color":"aqua"},{"text":"Switched to your ","color":"white"},{"text":"Personal Display","color":"yellow"},{"text":".","color":"white"}]

# If Group-Only Mode is active (or Group Mode is locked and player has no personal color)
execute unless entity @s[tag=mmt_active] if score #group_locked mmt_const matches 1 run tellraw @s [{"text":"<Extra Life MMT>: ","color":"red"},{"text":"Group Mode active, there are no personal displays available.","color":"white"}]
execute unless entity @s[tag=mmt_active] if score #group_locked mmt_const matches 1 run return 0

# Standard check when not in Group-Only Mode
execute unless entity @s[tag=mmt_active] run tellraw @s [{"text":"<Extra Life MMT>: ","color":"red"},{"text":"You haven't claimed a fundraiser color yet! Open ","color":"white"},{"text":"Config -> Choose Fundraiser Color","color":"aqua"},{"text":" first.","color":"white"}]
execute unless entity @s[tag=mmt_active] run return 0

scoreboard players operation #v_idx mmt_const = @s mmt_player
scoreboard players remove #v_idx mmt_const 1
execute store result storage mmt:temp view.idx int 1 run scoreboard players get #v_idx mmt_const

function mmt:boards/fetch_view_color with storage mmt:temp view
function mmt:boards/apply_personal_sidebar with storage mmt:temp view

tag @s remove mmt_global_view
tellraw @s [{"text":"<Extra Life MMT> ","color":"aqua"},{"text":"Switched to your ","color":"white"},{"text":"Personal Display","color":"yellow"},{"text":".","color":"white"}]

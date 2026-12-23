execute unless entity @s[tag=mct_active] run return 0

execute store result storage mct:temp leave.id int 1 run scoreboard players get @s mct_player
function mct:onboarding/release_slot with storage mct:temp leave

# Check for Solo Player
function mct:boards/sync_solo_mode

team leave @s
tag @s remove mct_active
tag @s remove mct_global_view
scoreboard players reset @s mct_player
scoreboard players reset @s mct_last_amt
scoreboard players reset @s mct_last_grp

tellraw @s [{"text":"<MCT> ","color":"aqua"},{"text":"You left your fundraiser color. That color is now open for others.","color":"white"}]
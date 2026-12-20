execute unless entity @s[tag=mmt_active] run return 0

execute store result storage mmt:temp leave.id int 1 run scoreboard players get @s mmt_player
function mmt:onboarding/release_slot with storage mmt:temp leave

# Check for Solo Player
function mmt:boards/sync_solo_mode

team leave @s
tag @s remove mmt_active
tag @s remove mmt_global_view
scoreboard players reset @s mmt_player
scoreboard players reset @s mmt_last_amt

tellraw @s [{"text":"<Extra Life MMT> ","color":"aqua"},{"text":"You left your fundraiser color. That color is now open for others.","color":"white"}]
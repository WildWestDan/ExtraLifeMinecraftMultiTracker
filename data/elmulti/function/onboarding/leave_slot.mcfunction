execute unless entity @s[tag=elmulti_active] run return 0

execute store result storage elmulti:temp leave.id int 1 run scoreboard players get @s elmulti_player
function elmulti:onboarding/release_slot with storage elmulti:temp leave

# Check for Solo Player
function elmulti:boards/sync_solo_mode

team leave @s
tag @s remove elmulti_active
tag @s remove elmulti_global_view
scoreboard players reset @s elmulti_player

tellraw @s [{"text":"<Extra Life Tracker> ","color":"yellow"},{"text":"You left your fundraiser color. That color is now open for others.","color":"white"}]
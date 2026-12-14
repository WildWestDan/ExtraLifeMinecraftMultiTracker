execute unless entity @s[tag=elmulti_active] run return 0

execute store result storage elmulti:temp leave.id int 1 run scoreboard players get @s elmulti_player
function elmulti:onboarding/release_slot with storage elmulti:temp leave

team leave @s
tag @s remove elmulti_active
tag @s remove elmulti_global_view
scoreboard players reset @s elmulti_player

tellraw @s [{"text":"[EL Multi-Tracker] ","color":"yellow"},{"text":"You left your fundraiser team. Your color slot is now open for others.","color":"white"}]
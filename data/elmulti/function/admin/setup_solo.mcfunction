tag @s add elmulti_joined
tag @s remove elmulti_setup_pending


scoreboard players set #group_locked elmulti_const 0
function elmulti:boards/sync_solo_mode
tellraw @s [{"text":"Extra Life Admin: ","color":"aqua"},{"text":"Configured for ","color":"white"},{"text":"Solo Fundraiser","color":"yellow"},{"text":" mode! Pick your color to get started.","color":"white"}]
dialog show @s elmulti:onboarding
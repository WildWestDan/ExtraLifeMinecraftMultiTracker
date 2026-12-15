tag @s add mmt_joined
tag @s remove mmt_setup_pending


scoreboard players set #group_locked mmt_const 0
function mmt:boards/sync_solo_mode
tellraw @s [{"text":"<Extra Life MMT> ","color":"aqua"},{"text":"Configured for ","color":"white"},{"text":"Solo Fundraiser","color":"yellow"},{"text":" mode! Pick your color to get started.","color":"white"}]
dialog show @s mmt:onboarding
tag @s add mct_joined
tag @s remove mct_setup_pending


scoreboard players set #group_locked mct_const 0
function mct:boards/sync_solo_mode
tellraw @s [{"text":"<MCT> ","color":"aqua"},{"text":"Configured for ","color":"white"},{"text":"Solo Fundraiser","color":"yellow"},{"text":" mode! Pick your color to get started.","color":"white"}]
dialog show @s mct:onboarding
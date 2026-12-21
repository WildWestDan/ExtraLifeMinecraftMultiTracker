tag @s add mct_joined
tag @s remove mct_setup_pending

scoreboard players set #group_locked mct_const 0
function mct:boards/sync_solo_mode

dialog show @s mct:init2
tag @s add mmt_joined
tag @s remove mmt_setup_pending

scoreboard players set #group_locked mmt_const 0
function mmt:boards/sync_solo_mode

dialog show @s mmt:init2
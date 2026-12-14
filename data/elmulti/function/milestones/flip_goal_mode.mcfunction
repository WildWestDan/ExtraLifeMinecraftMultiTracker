# Use a flag on first match so second doesn't overwrite it:
$execute if data storage elmulti:players p$(id){goal_mode:"stretch"} run scoreboard players set #was_stretch elmulti_const 1
$execute unless data storage elmulti:players p$(id){goal_mode:"stretch"} run scoreboard players set #was_stretch elmulti_const 0

$execute if score #was_stretch elmulti_const matches 0 run data modify storage elmulti:players p$(id).goal_mode set value "stretch"
$execute if score #was_stretch elmulti_const matches 1 run data modify storage elmulti:players p$(id).goal_mode set value "campaign"

function elmulti:boards/update_personal_goal with storage elmulti:temp gm
execute if score #is_group_mode elmulti_const matches 0 run function elmulti:boards/mirror_solo_to_global
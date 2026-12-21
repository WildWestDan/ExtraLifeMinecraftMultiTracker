# Use a flag on first match so second doesn't overwrite it:
$execute if data storage mct:players p$(id){goal_mode:"stretch"} run scoreboard players set #was_stretch mct_const 1
$execute unless data storage mct:players p$(id){goal_mode:"stretch"} run scoreboard players set #was_stretch mct_const 0

$execute if score #was_stretch mct_const matches 0 run data modify storage mct:players p$(id).goal_mode set value "stretch"
$execute if score #was_stretch mct_const matches 1 run data modify storage mct:players p$(id).goal_mode set value "campaign"

function mct:boards/update_personal_goal with storage mct:temp gm
execute if score #is_group_mode mct_const matches 0 run function mct:boards/mirror_solo_to_global
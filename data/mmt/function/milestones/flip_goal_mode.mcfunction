# Use a flag on first match so second doesn't overwrite it:
$execute if data storage mmt:players p$(id){goal_mode:"stretch"} run scoreboard players set #was_stretch mmt_const 1
$execute unless data storage mmt:players p$(id){goal_mode:"stretch"} run scoreboard players set #was_stretch mmt_const 0

$execute if score #was_stretch mmt_const matches 0 run data modify storage mmt:players p$(id).goal_mode set value "stretch"
$execute if score #was_stretch mmt_const matches 1 run data modify storage mmt:players p$(id).goal_mode set value "campaign"

function mmt:boards/update_personal_goal with storage mmt:temp gm
execute if score #is_group_mode mmt_const matches 0 run function mmt:boards/mirror_solo_to_global
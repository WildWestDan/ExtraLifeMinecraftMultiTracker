$execute store result score #ms_len elmulti_const run data get storage elmulti:players p$(id).milestones
execute if score #ms_len elmulti_const matches 0 run tellraw @s [{"text":"<Extra Life Tracker> ","color":"red"},{"text":"No milestones imported yet! Hold your Milestone Book and click ","color":"white"},{"text":"[Save Book]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"/trigger elmulti_book set 2"}},{"text":" to set your Goals and Milestones.","color":"white"}]
execute if score #ms_len elmulti_const matches 0 run return 0

tellraw @s [{"text":"<Extra Life Tracker> ","color":"aqua"},{"text":"Click your next active milestone:","color":"white"}]
scoreboard players set #ms_i elmulti_const 0
function elmulti:milestones/picker_loop
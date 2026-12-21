$execute store result score #ms_len mct_const run data get storage mct:players p$(id).milestones
execute if score #ms_len mct_const matches 0 run tellraw @s [{"text":"<MCT> ","color":"red"},{"text":"No milestones imported yet! Hold your Milestone Book and click ","color":"white"},{"text":"[Save Book]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"trigger mct_book set 2"}},{"text":" to set your Goals and Milestones.","color":"white"}]
execute if score #ms_len mct_const matches 0 run return 0

tellraw @s [{"text":"<MCT> ","color":"aqua"},{"text":"Click your next active milestone:","color":"white"}]
scoreboard players set #ms_i mct_const 0
function mct:milestones/picker_loop
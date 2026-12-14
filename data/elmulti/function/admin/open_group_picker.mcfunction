execute store result score #ms_len elmulti_const run data get storage elmulti:global data.milestones
execute if score #ms_len elmulti_const matches 0 run tellraw @s [{"text":"<Extra Life Tracker> ","color":"red"},{"text":"No group milestones saved yet! Hold your Group Book and click ","color":"white"},{"text":"[Save Group Book]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"/trigger elmulti_admin set 2"}},{"text":".","color":"white"}]
execute if score #ms_len elmulti_const matches 0 run return 0

tellraw @s [{"text":"<Extra Life Tracker> ","color":"aqua"},{"text":"Click the next active Group Milestone:","color":"white"}]
scoreboard players set #ms_i elmulti_const 0
function elmulti:admin/group_picker_loop
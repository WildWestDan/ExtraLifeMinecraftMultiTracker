execute store result score #ms_len mct_const run data get storage mct:global data.milestones
execute if score #ms_len mct_const matches 0 run tellraw @s [{"text":"<MCT> ","color":"red"},{"text":"No group milestones saved yet! Hold your Group Book and click ","color":"white"},{"text":"[Save Group Book]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"trigger mct_admin set 2"}},{"text":".","color":"white"}]
execute if score #ms_len mct_const matches 0 run return 0

tellraw @s [{"text":"<MCT> ","color":"aqua"},{"text":"Click the next active Group Milestone:","color":"white"}]
scoreboard players set #ms_i mct_const 0
function mct:admin/group_picker_loop
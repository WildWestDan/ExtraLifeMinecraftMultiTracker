execute store result score #ms_len mmt_const run data get storage mmt:global data.milestones
execute if score #ms_len mmt_const matches 0 run tellraw @s [{"text":"<Extra Life MMT> ","color":"red"},{"text":"No group milestones saved yet! Hold your Group Book and click ","color":"white"},{"text":"[Save Group Book]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"/trigger mmt_admin set 2"}},{"text":".","color":"white"}]
execute if score #ms_len mmt_const matches 0 run return 0

tellraw @s [{"text":"<Extra Life MMT> ","color":"aqua"},{"text":"Click the next active Group Milestone:","color":"white"}]
scoreboard players set #ms_i mmt_const 0
function mmt:admin/group_picker_loop
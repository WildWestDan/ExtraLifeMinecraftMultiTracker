tag @s add elmulti_joined
tag @s remove elmulti_setup_pending

scoreboard players set #group_locked elmulti_const 0
function elmulti:boards/sync_solo_mode

tellraw @s [{"text":"Extra Life Admin: ","color":"aqua"},{"text":"Which goals & milestones would you like to set up first?\n","color":"white"},{"text":"[My Goals & Milestones]","color":"green","bold":true,"hover_event":{"action":"show_text","value":[{"text":"Opens the color picker so you can claim a color and set up your personal Milestone Book.","color":"white"}]},"click_event":{"action":"run_command","command":"/trigger ExtraLifeMultiTracker set 2"}},{"text":"  ","color":"white"},{"text":"[Group Goals & Milestones]","color":"gold","bold":true,"hover_event":{"action":"show_text","value":[{"text":"Locks the tracker into Group Mode and gives you the Group Milestone Book first.","color":"white"}]},"click_event":{"action":"run_command","command":"/trigger elmulti_admin set 9"}}]
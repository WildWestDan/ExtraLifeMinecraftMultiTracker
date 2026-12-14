# Check if group goals or milestones already exist
scoreboard players set #has_group_saved elmulti_const 0
execute unless data storage elmulti:global data{campaign_goal:"Not Set"} run scoreboard players set #has_group_saved elmulti_const 1
execute store result score #saved_len elmulti_const run data get storage elmulti:global data.milestones
execute if score #saved_len elmulti_const matches 1.. run scoreboard players set #has_group_saved elmulti_const 1

execute if score #has_group_saved elmulti_const matches 1 run function elmulti:admin/build_saved_group_book
execute if score #has_group_saved elmulti_const matches 1 run return 1

# Starter Group Book (fits cleanly with no scrollbar)
give @s minecraft:writable_book[minecraft:custom_name={"text":"Extra Life Group Book","color":"gold","italic":false},minecraft:writable_book_content={pages:["$2500\n$5000\n\nLine 1: Campaign Goal\nLine 2: Stretch Goal\nPages 2+: Milestones\n(1 per page)","$500\nServer Drop Party\n\nLine 1: $ Amount\nLine 2: Description","$1000\nEnder Dragon Fight\n\nLine 1: $ Amount\nLine 2: Description"]}] 1

tellraw @s [{"text":"[EL Admin] ","color":"aqua"},{"text":"Given Group Milestone Book! Edit it, hold it in your main hand, and click ","color":"white"},{"text":"[Save Group Book]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"/trigger elmulti_admin set 2"}},{"text":" to set Group Goals and Milestones.","color":"white"}]
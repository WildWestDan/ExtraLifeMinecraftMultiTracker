# Check if player has an active slot
execute if entity @s[tag=elmulti_active] store result storage elmulti:temp export.id int 1 run scoreboard players get @s elmulti_player
execute if entity @s[tag=elmulti_active] run function elmulti:books/check_saved_book with storage elmulti:temp export
execute if entity @s[tag=elmulti_active] if score #has_saved elmulti_const matches 1 run return 1

# Starter Player Book (fits cleanly with no scrollbar)
give @s minecraft:writable_book[minecraft:custom_name={"text":"Extra Life Milestone Book","color":"aqua","italic":false},minecraft:writable_book_content={pages:["$500\n$1000\n\nLine 1: Campaign Goal\nLine 2: Stretch Goal\nPages 2+: Milestones\n(1 per page)","$50\nDye Beard\n\nLine 1: $ Amount\nLine 2: Description","$150\nShave Head\n\nLine 1: $ Amount\nLine 2: Description"]}] 1

tellraw @s [{"text":"[EL Multi-Tracker] ","color":"aqua"},{"text":"Given Milestone Book! Edit it, then hold it in your main hand, and click ","color":"white"},{"text":"[Save Book]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"/trigger elmulti_book set 2"}},{"text":" to set your Goals and Milestones.","color":"white"}]
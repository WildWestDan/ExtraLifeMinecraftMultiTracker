# If not locked to Group Mode yet, warn the admin and ask for confirmation
execute unless score #group_locked elmulti_const matches 1 run dialog show @s elmulti:admin_confirm_group_lock
execute unless score #group_locked elmulti_const matches 1 run return 0

# Check if group goals or milestones already exist
scoreboard players set #has_group_saved elmulti_const 0
execute unless data storage elmulti:global data{campaign_goal:"Not Set"} run scoreboard players set #has_group_saved elmulti_const 1
execute store result score #saved_len elmulti_const run data get storage elmulti:global data.milestones
execute if score #saved_len elmulti_const matches 1.. run scoreboard players set #has_group_saved elmulti_const 1

execute if score #has_group_saved elmulti_const matches 1 run function elmulti:admin/build_saved_group_book
execute if score #has_group_saved elmulti_const matches 1 run return 1

# Starter Group Book
give @s minecraft:writable_book[minecraft:custom_name={"color":"aqua","text":"Extra Life Group Milestone Book","italic":false},minecraft:writable_book_content={pages:[{raw:"$2500\n$5000\n\n  ---- This Page ----\nLine 1: Group Goal\n\nLine 2: Stretch Goal (Optional)\n\n\n  ---- Pages 2+ ----\nMilestones: 1 per page"},{raw:"$250\nNaked & Afraid\n\n --- Page Format ---\nLine 1: Dollar Amount\nLine 2: Description\n\n\nTop two lines on each page need to match this format EXACTLY!"},{raw:"$1000\nNether Hour\n\n\nThree Milestones will show at a time!\n\nEmpty Pages delete  when book is closed\n\nDelete all this text to keep character count down"},{raw:"$5000\nEnder Dragon Fight"}]}] 1

tellraw @s [{"text":"Extra Life Admin: ","color":"aqua"},{"text":"Here's the Group Milestone Book! Edit it, hold it in your main hand, and click ","color":"white"},{"text":"[Save Group Book]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"/trigger elmulti_admin set 2"}},{"text":" to set Group Goals and Milestones.","color":"white"}]

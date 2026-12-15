# If not locked to Group Mode yet, warn the admin and ask for confirmation
execute unless score #group_locked mmt_const matches 1 run dialog show @s mmt:admin_confirm_group_lock
execute unless score #group_locked mmt_const matches 1 run return 0

# Check if group goals or milestones already exist
scoreboard players set #has_group_saved mmt_const 0
execute unless data storage mmt:global data{campaign_goal:"Not Set"} run scoreboard players set #has_group_saved mmt_const 1
execute store result score #saved_len mmt_const run data get storage mmt:global data.milestones
execute if score #saved_len mmt_const matches 1.. run scoreboard players set #has_group_saved mmt_const 1

execute if score #has_group_saved mmt_const matches 1 run function mmt:admin/build_saved_group_book
execute if score #has_group_saved mmt_const matches 1 run return 1

# Starter Group Book
give @s minecraft:writable_book[minecraft:custom_name={"color":"aqua","text":"Extra Life Group Milestone Book","italic":false},minecraft:writable_book_content={pages:[{raw:"$2500\n$5000\n\n  ---- This Page ----\n\nLine 1: Campaign Goal\nLine 2: Stretch Goal\n(Optional)\n\n$ and Numbers ONLY\n\n  ---- Pages 2+ ----\nMilestones: 1 per page"},{raw:"$250\nNaked & Afraid\n\n --Milestone Format--\n\nLine 1: $Amount\nLine 2: Short Desc.\n\n\nTop two lines on each page need to match this format EXACTLY!"},{raw:"$1000\nNether Hour\n\n-------------------\nDO NOT SIGN THIS BOOK\n\nAnything below line 2 doesn't matter\n\nAdd as many pages as you want! To remove milestones, clear all text from those pages pages to delete them."},{raw:"$5000\nEnder Dragon Fight\n\n-------------------\nThree Milestones will show on your Display at a time!\n\nYou read the thing about not signing the book, right? If you sign the book, you WILL have to write your milestones again!"},{raw:"$7500\nDragon + Wither\n\n-------------------\nThis is an example of a Stretch Goal Milestone.\n\nI don't think the example is actually a good idea for a fight though. But you do you!"}]}] 1

tellraw @s [{"text":"<Extra Life MMT> ","color":"aqua"},{"text":"Here's the Group Milestone Book! Edit it, hold it in your main hand, and click ","color":"white"},{"text":"[Save Group Book]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"/trigger mmt_admin set 2"}},{"text":" to set Group Goals and Milestones.","color":"white"}]
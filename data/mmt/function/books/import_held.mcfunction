execute unless entity @s[tag=mmt_active] run tellraw @s [{"text":"<Extra Life MMT> ","color":"red"},{"text":"Claim a fundraising color first using ","color":"white"},{"text":"[/trigger ExtraLifeMMT]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"/trigger ExtraLifeMMT"}},{"text":".","color":"white"}]
execute unless entity @s[tag=mmt_active] run return 0

# Verify player is holding a Book & Quill in mainhand
execute unless items entity @s weapon.mainhand minecraft:writable_book run tellraw @s [{"text":"<Extra Life MMT> ","color":"red"},{"text":"Hold your Milestone Book & Quill in your main hand first!","color":"white"}]
execute unless items entity @s weapon.mainhand minecraft:writable_book run return 0

# Copy pages from held book into temporary storage
data remove storage mmt:temp book
data modify storage mmt:temp book.pages set from entity @s SelectedItem.components."minecraft:writable_book_content".pages

# Check that at least Page 1 exists
execute store result score #page_count mmt_const run data get storage mmt:temp book.pages
execute if score #page_count mmt_const matches 0 run tellraw @s [{"text":"<Extra Life MMT> ","color":"red"},{"text":"Your book is empty!","color":"white"}]
execute if score #page_count mmt_const matches 0 run return 0

# Store player's slot ID (1..16)
execute store result storage mmt:temp book.id int 1 run scoreboard players get @s mmt_player

# Parse Page 1 (Campaign Goal & Stretch Goal)
data modify storage mmt:temp split.raw set from storage mmt:temp book.pages[0].raw
# Fallback if plain string format is returned
execute unless data storage mmt:temp split.raw run data modify storage mmt:temp split.raw set from storage mmt:temp book.pages[0]
function mmt:books/split_newline

# Save Goals into player's storage
function mmt:books/save_goals with storage mmt:temp book

# Clear old milestones & loop Pages 2+ (index 1..page_count-1)
function mmt:books/clear_milestones with storage mmt:temp book
scoreboard players set #p_idx mmt_const 1
execute if score #p_idx mmt_const < #page_count mmt_const run function mmt:books/parse_page_loop

# Load milestones starting at index 0 onto the player's sidebar
scoreboard players set @s milestones 2
function mmt:milestones/select_milestone
scoreboard players reset @s milestones

tellraw @s [{"text":"<Extra Life MMT> ","color":"aqua"},{"text":"Nice work! Your Milestones & goals magically went from your book to the scoreboard on your right! If you ever want to add, remove, or edit your milestones & goals, you can request a fresh copy of your edited book from the Personal Config menu. You don't need to keep the one in your hand anymore.","color":"white"}]
execute if score #is_group_mode mmt_const matches 0 if entity @s[tag=mmt_active] run tellraw @s [{"text":"<Extra Life MMT> ","color":"aqua"},{"text":"If you're playing on a multiplayer server, but you're the only person fundraising, you can turn the scoreboard on globally for everyone else on the server from the Personal Config menu.","color":"white"}]
execute if score #is_group_mode mmt_const matches 1 if entity @s[tag=mmt_active] run tellraw @s [{"text":"<Extra Life MMT> ","color":"aqua"},{"text":"Remember, if you're fundraising with other people on a server, each of you can swap your Display between your own Total & Milestones and the Group Total & Milestones from the main menu!","color":"white"}]
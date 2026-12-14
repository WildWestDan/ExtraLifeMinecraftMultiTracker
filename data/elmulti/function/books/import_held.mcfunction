execute unless entity @s[tag=elmulti_active] run tellraw @s [{"text":"<Extra Life Tracker> ","color":"red"},{"text":"Claim a fundraising color first using ","color":"white"},{"text":"[/trigger elmulti]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"/trigger elmulti"}},{"text":".","color":"white"}]
execute unless entity @s[tag=elmulti_active] run return 0

# Verify player is holding a Book & Quill in mainhand
execute unless items entity @s weapon.mainhand minecraft:writable_book run tellraw @s [{"text":"<Extra Life Tracker> ","color":"red"},{"text":"Hold your Milestone Book & Quill in your main hand first!","color":"white"}]
execute unless items entity @s weapon.mainhand minecraft:writable_book run return 0

# Copy pages from held book into temporary storage
data remove storage elmulti:temp book
data modify storage elmulti:temp book.pages set from entity @s SelectedItem.components."minecraft:writable_book_content".pages

# Check that at least Page 1 exists
execute store result score #page_count elmulti_const run data get storage elmulti:temp book.pages
execute if score #page_count elmulti_const matches 0 run tellraw @s [{"text":"<Extra Life Tracker> ","color":"red"},{"text":"Your book is empty!","color":"white"}]
execute if score #page_count elmulti_const matches 0 run return 0

# Store player's slot ID (1..16)
execute store result storage elmulti:temp book.id int 1 run scoreboard players get @s elmulti_player

# Parse Page 1 (Campaign Goal & Stretch Goal)
data modify storage elmulti:temp split.raw set from storage elmulti:temp book.pages[0].raw
# Fallback if plain string format is returned
execute unless data storage elmulti:temp split.raw run data modify storage elmulti:temp split.raw set from storage elmulti:temp book.pages[0]
function elmulti:books/split_newline

# Save Goals into player's storage
function elmulti:books/save_goals with storage elmulti:temp book

# Clear old milestones & loop Pages 2+ (index 1..page_count-1)
function elmulti:books/clear_milestones with storage elmulti:temp book
scoreboard players set #p_idx elmulti_const 1
execute if score #p_idx elmulti_const < #page_count elmulti_const run function elmulti:books/parse_page_loop

# Load milestones starting at index 0 onto the player's sidebar
scoreboard players set @s milestones 2
function elmulti:milestones/select_milestone
scoreboard players reset @s milestones

tellraw @s [{"text":"<Extra Life Tracker> ","color":"dark_green"},{"text":"Nice work! Your Milestones & goals magically went from your book to the scoreboard on your right! If you want to select a different lilestone as the top one in that list, click here: ","color":"white"},{"text":"[Pick Active Milestone]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"/trigger milestones set 1"}}]
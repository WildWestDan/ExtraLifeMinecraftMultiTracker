execute unless entity @s[tag=mct_active] run tellraw @s [{"text":"<MCT> ","color":"red"},{"text":"Claim a fundraising color first using ","color":"white"},{"text":"[trigger MCT]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"trigger MCT"}},{"text":".","color":"white"}]
execute unless entity @s[tag=mct_active] run return 0

# Verify player is holding a Book & Quill in mainhand
execute unless items entity @s weapon.mainhand minecraft:writable_book run tellraw @s [{"text":"<MCT> ","color":"red"},{"text":"Hold your Milestone Book & Quill in your main hand first!","color":"white"}]
execute unless items entity @s weapon.mainhand minecraft:writable_book run return 0

# Copy pages from held book into temporary storage
data remove storage mct:temp book
data modify storage mct:temp book.pages set from entity @s SelectedItem.components."minecraft:writable_book_content".pages

# Check that at least Page 1 exists
execute store result score #page_count mct_const run data get storage mct:temp book.pages
execute if score #page_count mct_const matches 0 run tellraw @s [{"text":"<MCT> ","color":"red"},{"text":"Your book is empty!","color":"white"}]
execute if score #page_count mct_const matches 0 run return 0

# Store player's slot ID (1..16)
execute store result storage mct:temp book.id int 1 run scoreboard players get @s mct_player

# Parse Page 1 (Campaign Goal & Stretch Goal)
data modify storage mct:temp split.raw set from storage mct:temp book.pages[0].raw
# Fallback if plain string format is returned
execute unless data storage mct:temp split.raw run data modify storage mct:temp split.raw set from storage mct:temp book.pages[0]
function mct:books/split_newline

# Save Goals into player's storage
function mct:books/save_goals with storage mct:temp book

# Clear old milestones & loop Pages 2+ (index 1..page_count-1)
function mct:books/clear_milestones with storage mct:temp book
scoreboard players set #p_idx mct_const 1
execute if score #p_idx mct_const < #page_count mct_const run function mct:books/parse_page_loop

# Load milestones starting at index 0 onto the player's sidebar
scoreboard players set @s milestones 2
function mct:milestones/select_milestone
scoreboard players reset @s milestones

tellraw @s [{"text":"<MCT> ","color":"aqua"},{"text":"Nice work! Your Milestones & goals magically went from your book to the Display on your right (probably had something to do with redstone)! If you ever want to add, remove, or edit your milestones & goals, you can request a fresh copy of your edited book from the Personal Config menu. You don't need to keep the one in your hand anymore.","color":"white"}]
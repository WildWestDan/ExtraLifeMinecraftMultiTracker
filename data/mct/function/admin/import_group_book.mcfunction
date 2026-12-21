execute unless items entity @s weapon.mainhand minecraft:writable_book run tellraw @s [{"text":"<MCT> ","color":"red"},{"text":"Hold the Group Milestone Book & Quill in your main hand first!","color":"white"}]
execute unless items entity @s weapon.mainhand minecraft:writable_book run return 0

scoreboard players set #group_locked mct_const 1
function mct:boards/sync_solo_mode
scoreboard players display name .Header mct_global {"text":"GROUP MILESTONES","color":"gold"}

data remove storage mct:temp book
data modify storage mct:temp book.pages set from entity @s SelectedItem.components."minecraft:writable_book_content".pages

execute store result score #page_count mct_const run data get storage mct:temp book.pages
execute if score #page_count mct_const matches 0 run return 0

# Parse Page 1 (Group Campaign & Stretch Goals)
data modify storage mct:temp split.raw set from storage mct:temp book.pages[0].raw
execute unless data storage mct:temp split.raw run data modify storage mct:temp split.raw set from storage mct:temp book.pages[0]
function mct:books/split_newline

data modify storage mct:global data.campaign_goal set from storage mct:temp split.line1
data modify storage mct:global data.stretch_goal set from storage mct:temp split.line2
execute if data storage mct:temp split{line1:""} run data modify storage mct:global data.campaign_goal set value "Not Set"
execute if data storage mct:temp split{line1:" "} run data modify storage mct:global data.campaign_goal set value "Not Set"
execute if data storage mct:temp split{line2:""} run data modify storage mct:global data.stretch_goal set value "Not Set"
execute if data storage mct:temp split{line2:" "} run data modify storage mct:global data.stretch_goal set value "Not Set"

# Parse Pages 2+ into Group Milestones
data modify storage mct:global data.milestones set value []
scoreboard players set #p_idx mct_const 1
execute if score #p_idx mct_const < #page_count mct_const run function mct:admin/parse_group_loop

# Render index 0 onto mct_global
scoreboard players set @s mct_admin 200
function mct:admin/select_group_milestone
scoreboard players reset @s mct_admin

tellraw @s [{"text":"<MCT> ","color":"aqua"},{"text":"Nice work! Your Group Milestones & goals magically went from your book to the Display on your right! Feel free to trash that book now.","color":"white"}]
tellraw @s [{"text":"<MCT> ","color":"aqua"},{"text":"Remember, each fundraiser with their own color can swap their Display between their ","color":"white"},{"text":"[Personal Display]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"trigger mct_view set 1"}},{"text":" and the ","color":"white"},{"text":"[Global Display]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"trigger mct_view set 2"}},{"text":" from the main menu!","color":"white"}]
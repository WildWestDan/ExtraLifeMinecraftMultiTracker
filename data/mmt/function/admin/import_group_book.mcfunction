execute unless items entity @s weapon.mainhand minecraft:writable_book run tellraw @s [{"text":"<Extra Life MMT> ","color":"red"},{"text":"Hold the Group Milestone Book & Quill in your main hand first!","color":"white"}]
execute unless items entity @s weapon.mainhand minecraft:writable_book run return 0

scoreboard players set #group_locked mmt_const 1
scoreboard players set #is_group_mode mmt_const 1
scoreboard players display name .Header mmt_global {"text":"GROUP MILESTONES","color":"gold"}

data remove storage mmt:temp book
data modify storage mmt:temp book.pages set from entity @s SelectedItem.components."minecraft:writable_book_content".pages

execute store result score #page_count mmt_const run data get storage mmt:temp book.pages
execute if score #page_count mmt_const matches 0 run return 0

# Parse Page 1 (Group Campaign & Stretch Goals)
data modify storage mmt:temp split.raw set from storage mmt:temp book.pages[0].raw
execute unless data storage mmt:temp split.raw run data modify storage mmt:temp split.raw set from storage mmt:temp book.pages[0]
function mmt:books/split_newline

data modify storage mmt:global data.campaign_goal set from storage mmt:temp split.line1
data modify storage mmt:global data.stretch_goal set from storage mmt:temp split.line2
execute if data storage mmt:temp split{line1:""} run data modify storage mmt:global data.stretch_goal set value "Not Set"
execute if data storage mmt:temp split{line1:" "} run data modify storage mmt:global data.stretch_goal set value "Not Set"
execute if data storage mmt:temp split{line2:""} run data modify storage mmt:global data.stretch_goal set value "Not Set"
execute if data storage mmt:temp split{line2:" "} run data modify storage mmt:global data.stretch_goal set value "Not Set"

# Parse Pages 2+ into Group Milestones
data modify storage mmt:global data.milestones set value []
scoreboard players set #p_idx mmt_const 1
execute if score #p_idx mmt_const < #page_count mmt_const run function mmt:admin/parse_group_loop

# Render index 0 onto mmt_global
scoreboard players set @s mmt_admin 200
function mmt:admin/select_group_milestone
scoreboard players reset @s mmt_admin

tellraw @s [{"text":"<Extra Life MMT> ","color":"aqua"},{"text":"Nice work! Your Group Milestones & goals magically went from your book to the scoreboard on your right probably had something to do with redstone)! If you want to select a different milestone as the top one in that list, click here:\n","color":"white"},{"text":"[Change Group Top Milestone Here]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"/trigger mmt_admin set 3"}}]
tellraw @s [{"text":"<Extra Life MMT> ","color":"aqua"},{"text":"Remember, each fundraiser with their own color can swap their Display between their ","color":"white"},{"text":"[Personal Display]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"/trigger mmt_view set 1"}},{"text":" and the ","color":"white"},{"text":"[Global Display]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"/trigger mmt_view set 2"}},{"text":" from the main menu!","color":"white"}]
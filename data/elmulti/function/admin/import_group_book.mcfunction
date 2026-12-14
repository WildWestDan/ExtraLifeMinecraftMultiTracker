execute unless items entity @s weapon.mainhand minecraft:writable_book run tellraw @s [{"text":"<Extra Life Tracker> ","color":"red"},{"text":"Hold the Group Milestone Book & Quill in your main hand first!","color":"white"}]
execute unless items entity @s weapon.mainhand minecraft:writable_book run return 0

scoreboard players set #group_locked elmulti_const 1
scoreboard players set #is_group_mode elmulti_const 1
scoreboard players display name .Header elmulti_global {"text":"GROUP MILESTONES","color":"gold"}

data remove storage elmulti:temp book
data modify storage elmulti:temp book.pages set from entity @s SelectedItem.components."minecraft:writable_book_content".pages

execute store result score #page_count elmulti_const run data get storage elmulti:temp book.pages
execute if score #page_count elmulti_const matches 0 run return 0

# Parse Page 1 (Group Campaign & Stretch Goals)
data modify storage elmulti:temp split.raw set from storage elmulti:temp book.pages[0].raw
execute unless data storage elmulti:temp split.raw run data modify storage elmulti:temp split.raw set from storage elmulti:temp book.pages[0]
function elmulti:books/split_newline

data modify storage elmulti:global data.campaign_goal set from storage elmulti:temp split.line1
data modify storage elmulti:global data.stretch_goal set from storage elmulti:temp split.line2
execute if data storage elmulti:temp split{line1:""} run data modify storage elmulti:global data.stretch_goal set value "Not Set"
execute if data storage elmulti:temp split{line1:" "} run data modify storage elmulti:global data.stretch_goal set value "Not Set"
execute if data storage elmulti:temp split{line2:""} run data modify storage elmulti:global data.stretch_goal set value "Not Set"
execute if data storage elmulti:temp split{line2:" "} run data modify storage elmulti:global data.stretch_goal set value "Not Set"

# Parse Pages 2+ into Group Milestones
data modify storage elmulti:global data.milestones set value []
scoreboard players set #p_idx elmulti_const 1
execute if score #p_idx elmulti_const < #page_count elmulti_const run function elmulti:admin/parse_group_loop

# Render index 0 onto elmulti_global
scoreboard players set @s elmulti_admin 200
function elmulti:admin/select_group_milestone
scoreboard players reset @s elmulti_admin

tellraw @s [{"text":"<Extra Life Tracker> ","color":"dark_green"},{"text":"Nice work! Your Group Milestones & goals magically went from your book to the scoreboard on your right! If you want to select a different lilestone as the top one in that list, click here:\n","color":"white"},{"text":"[Change Group Top Milestone Here]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"/trigger elmulti_admin set 3"}}]
tellraw @s [{"text":"<Extra Life Tracker> ","color":"dark_green"},{"text":"Remember, each fundraiser with their own color can swap their Display between their own Total & Milestones and the Group Total & Milestones from the main menu!","color":"white"}]
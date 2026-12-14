# Welcome Message for New Players (only after initialization and setup prompt)
execute as @a[tag=!elmulti_joined,tag=!elmulti_setup_pending] if score #initialized elmulti_const matches 1 run function elmulti:onboarding/welcome_new

# Menu Triggers (1 = Main Menu, 2+ = Onboarding / Choose Color)
execute as @a[scores={ExtraLifeMultiTracker=1}] run dialog show @s elmulti:main_menu
execute as @a[scores={ExtraLifeMultiTracker=2..}] run dialog show @s elmulti:onboarding
scoreboard players reset @a ExtraLifeMultiTracker
scoreboard players enable @a ExtraLifeMultiTracker

# Quick Donation Trigger (/trigger donation)
execute as @a[scores={elmulti_donation=1..}] run dialog show @s elmulti:donation
scoreboard players reset @a elmulti_donation
scoreboard players enable @a elmulti_donation

# Donation Math Triggers
execute as @a[scores={elmulti_dono_add=1..}] run function elmulti:donos/dono_add
scoreboard players enable @a elmulti_dono_add

execute as @a[scores={elmulti_dono_remove=1..}] run function elmulti:donos/dono_remove
scoreboard players enable @a elmulti_dono_remove

# Onboarding: Claim Slot (1..16)
execute as @a[scores={elmulti_claim=1..16}] run function elmulti:onboarding/claim_slot
scoreboard players reset @a elmulti_claim
scoreboard players enable @a elmulti_claim

# Book Actions (1 = Give Template Book, 2 = Import/Update from Held Book)
execute as @a[scores={elmulti_book=1}] run function elmulti:books/give_template
execute as @a[scores={elmulti_book=2}] run function elmulti:books/import_held
scoreboard players reset @a elmulti_book
scoreboard players enable @a elmulti_book

# Milestones (1 = Open Dynamic Picker, 2.. = Select Milestone Index)
execute as @a[scores={milestones=1}] run function elmulti:milestones/open_picker
execute as @a[scores={milestones=2..}] run function elmulti:milestones/select_milestone
scoreboard players reset @a milestones
scoreboard players enable @a milestones

# Toggle Campaign Goal vs Stretch Goal on Sidebar
execute as @a[scores={elmulti_goal_mode=1..}] run function elmulti:milestones/toggle_goal_mode
scoreboard players reset @a elmulti_goal_mode
scoreboard players enable @a elmulti_goal_mode

# Display View Triggers (1 = Personal Display, 2 = Global Display, 3 = Hide Your Display)
execute as @a[scores={elmulti_view=1}] run function elmulti:boards/view_personal
execute as @a[scores={elmulti_view=2}] run function elmulti:boards/view_global
execute as @a[scores={elmulti_view=3}] run function elmulti:boards/view_hidden
scoreboard players reset @a elmulti_view
scoreboard players enable @a elmulti_view

# Leave Team / Free Slot
execute as @a[scores={elmulti_leave=1..}] run function elmulti:onboarding/leave_slot
scoreboard players reset @a elmulti_leave
scoreboard players enable @a elmulti_leave

# Solo Settings (1 = Show Global Sidebar, 2 = Hide Global Sidebar)
execute as @a[scores={elmulti_solo=1}] run function elmulti:boards/show_global_sidebar
execute as @a[scores={elmulti_solo=2}] run function elmulti:boards/hide_global_sidebar
scoreboard players reset @a elmulti_solo
scoreboard players enable @a elmulti_solo

# Admin Menu & Actions (Admin tag only)
execute as @a[tag=elmulti_admin,scores={elmulti_admin=1}] run dialog show @s elmulti:group_menu
execute as @a[tag=elmulti_admin,scores={elmulti_admin=2}] run function elmulti:admin/import_group_book
execute as @a[tag=elmulti_admin,scores={elmulti_admin=3}] run function elmulti:admin/open_group_picker
execute as @a[tag=elmulti_admin,scores={elmulti_admin=4}] run function elmulti:admin/toggle_group_goal
execute as @a[tag=elmulti_admin,scores={elmulti_admin=5}] run function elmulti:init
execute as @a[tag=elmulti_admin,scores={elmulti_admin=6}] run function elmulti:admin/give_group_book
execute as @a[tag=elmulti_admin,scores={elmulti_admin=8}] run function elmulti:admin/randomize_colors
execute as @a[tag=elmulti_admin,scores={elmulti_admin=9}] run function elmulti:admin/confirm_lock_and_give_book
execute as @a[tag=elmulti_admin,scores={elmulti_admin=10}] run function elmulti:admin/keep_group_mode
execute as @a[tag=elmulti_admin,scores={elmulti_admin=11}] run function elmulti:admin/unlock_to_solo_mode
execute as @a[tag=elmulti_admin,scores={elmulti_admin=12}] run function elmulti:admin/setup_solo
execute as @a[tag=elmulti_admin,scores={elmulti_admin=13}] run function elmulti:admin/setup_group_individual
execute as @a[tag=elmulti_admin,scores={elmulti_admin=14}] run function elmulti:admin/setup_group_only
execute as @a[tag=elmulti_admin,scores={elmulti_admin=101..116}] run function elmulti:admin/free_slot
execute as @a[tag=elmulti_admin,scores={elmulti_admin=199}] run function elmulti:admin/clear_all_colors

execute as @a[tag=elmulti_admin,scores={elmulti_admin=200..}] run function elmulti:admin/select_group_milestone
scoreboard players reset @a elmulti_admin
scoreboard players enable @a[tag=elmulti_admin] elmulti_admin

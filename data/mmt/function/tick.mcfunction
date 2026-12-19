# Welcome Message for New Players (only after initialization and setup prompt)
execute as @a[tag=!mmt_joined,tag=!mmt_setup_pending] if score #initialized mmt_const matches 1 run function mmt:onboarding/welcome_new

# Menu Triggers (1 = Main Menu, 2+ = Onboarding / Choose Color)
execute as @a[scores={ExtraLifeMMT=1}] unless score #elhc mmt_elhc matches 1 run dialog show @s mmt:main_menu
execute as @a[scores={ExtraLifeMMT=1}] if score #elhc mmt_elhc matches 1 run dialog show @s mmt:main_menu_elhc

execute as @a[scores={ExtraLifeMMT=2..}] run dialog show @s mmt:onboarding
scoreboard players reset @a ExtraLifeMMT
scoreboard players enable @a ExtraLifeMMT

# Quick Donation Trigger (trigger donation)
execute as @a[scores={mmt_donation=1..}] run dialog show @s mmt:donation
scoreboard players reset @a mmt_donation
scoreboard players enable @a mmt_donation

# Donation Math Triggers
execute as @a[scores={mmt_dono_add=1..}] run function mmt:donos/dono_add
scoreboard players enable @a mmt_dono_add

execute as @a[scores={mmt_dono_remove=1..}] run function mmt:donos/dono_remove
scoreboard players enable @a mmt_dono_remove

# Onboarding: Claim Slot (1..16)
execute as @a[scores={mmt_claim=1..16}] run function mmt:onboarding/claim_slot
scoreboard players reset @a mmt_claim
scoreboard players enable @a mmt_claim

# Book Actions (1 = Give Template Book, 2 = Import/Update from Held Book)
execute as @a[scores={mmt_book=1}] run function mmt:books/give_template
execute as @a[scores={mmt_book=2}] run function mmt:books/import_held
scoreboard players reset @a mmt_book
scoreboard players enable @a mmt_book

# Milestones (1 = Open Dynamic Picker, 2.. = Select Milestone Index)
execute as @a[scores={milestones=1}] run function mmt:milestones/open_picker
execute as @a[scores={milestones=2..}] run function mmt:milestones/select_milestone
scoreboard players reset @a milestones
scoreboard players enable @a milestones

# Toggle Campaign Goal vs Stretch Goal on Sidebar
execute as @a[scores={mmt_goal_mode=1..}] run function mmt:milestones/toggle_goal_mode
scoreboard players reset @a mmt_goal_mode
scoreboard players enable @a mmt_goal_mode

# Extra Life Hardcore personal sidebar (1 = Enable, 2 = Disable)
execute as @a[scores={mmt_elhc=1}] run function mmt:elhc/enable_sidebar
execute as @a[scores={mmt_elhc=2}] run function mmt:elhc/disable_sidebar
scoreboard players reset @a mmt_elhc
scoreboard players enable @a mmt_elhc

# Extra Life Hardcore offline campaign totals
execute as @a[scores={mmt_elhc_offline_add=1..}] run function mmt:elhc/offline_add
scoreboard players reset @a mmt_elhc_offline_add
scoreboard players enable @a mmt_elhc_offline_add

execute as @a[scores={mmt_elhc_offline_remove=1..}] run function mmt:elhc/offline_remove
scoreboard players reset @a mmt_elhc_offline_remove
scoreboard players enable @a mmt_elhc_offline_remove

# Display View Triggers (1 = Personal Display, 2 = Global Display, 3 = Hide Your Display)
execute as @a[scores={mmt_view=1}] run function mmt:boards/view_personal
execute as @a[scores={mmt_view=2}] run function mmt:boards/view_global
execute as @a[scores={mmt_view=3}] run function mmt:boards/view_hidden
scoreboard players reset @a mmt_view
scoreboard players enable @a mmt_view

# Leave Team / Free Slot
execute as @a[scores={mmt_leave=1..}] run function mmt:onboarding/leave_slot
scoreboard players reset @a mmt_leave
scoreboard players enable @a mmt_leave

# Solo Settings (1 = Show Global Sidebar, 2 = Hide Global Sidebar, 3 = Keep Group Mode, 4 = Switch to Solo Mode)
execute as @a[scores={mmt_solo=1}] run function mmt:boards/show_global_sidebar
execute as @a[scores={mmt_solo=2}] run function mmt:boards/hide_global_sidebar
execute as @a[scores={mmt_solo=3}] run function mmt:admin/keep_group_mode
execute as @a[scores={mmt_solo=4}] run function mmt:admin/unlock_to_solo_mode
scoreboard players reset @a mmt_solo
scoreboard players enable @a mmt_solo

# Admin Menu & Actions (Admin tag only)
execute as @a[tag=mmt_grant_group_config,scores={mmt_admin=1}] run dialog show @s mmt:group_menu
execute as @a[tag=mmt_grant_group_config,scores={mmt_admin=2}] run function mmt:admin/import_group_book
execute as @a[tag=mmt_grant_group_config,scores={mmt_admin=3}] run function mmt:admin/open_group_picker
execute as @a[tag=mmt_grant_group_config,scores={mmt_admin=4}] run function mmt:admin/toggle_group_goal
execute as @a[tag=mmt_grant_group_config,scores={mmt_admin=5}] run function mmt:init
execute as @a[tag=mmt_grant_group_config,scores={mmt_admin=6}] run function mmt:admin/give_group_book
execute as @a[tag=mmt_grant_group_config,scores={mmt_admin=8}] run function mmt:admin/randomize_colors
execute as @a[tag=mmt_grant_group_config,scores={mmt_admin=9}] run function mmt:admin/confirm_lock_and_give_book
execute as @a[tag=mmt_grant_group_config,scores={mmt_admin=10}] run function mmt:admin/keep_group_mode
execute as @a[tag=mmt_grant_group_config,scores={mmt_admin=11}] run function mmt:admin/unlock_to_solo_mode
execute as @a[tag=mmt_grant_group_config,scores={mmt_admin=12}] run function mmt:admin/setup_solo
execute as @a[tag=mmt_grant_group_config,scores={mmt_admin=13}] run function mmt:admin/setup_group_individual
execute as @a[tag=mmt_grant_group_config,scores={mmt_admin=14}] run function mmt:admin/setup_group_only
execute as @a[tag=mmt_grant_group_config,scores={mmt_admin=101..116}] run function mmt:admin/free_slot
execute as @a[tag=mmt_grant_group_config,scores={mmt_admin=199}] run function mmt:admin/clear_all_colors
execute as @a[tag=mmt_grant_group_config,scores={mmt_admin=200..}] run function mmt:admin/select_group_milestone
scoreboard players reset @a mmt_admin
scoreboard players enable @a[tag=mmt_grant_group_config] mmt_admin

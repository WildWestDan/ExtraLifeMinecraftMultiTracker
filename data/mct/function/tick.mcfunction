# Welcome Message for New Players (only after initialization and setup prompt)
execute as @a[tag=!mct_joined,tag=!mct_setup_pending] if score #initialized mct_const matches 1 run function mct:onboarding/welcome_new

# Menu Triggers (1 = Main Menu, 2+ = Onboarding / Choose Color)
execute as @a[scores={MCT=1}] unless score #elhc mct_elhc matches 1 run dialog show @s mct:main_menu
execute as @a[scores={MCT=1}] if score #elhc mct_elhc matches 1 run dialog show @s mct:main_menu_elhc

execute as @a[scores={MCT=2..}] run dialog show @s mct:onboarding
scoreboard players reset @a MCT
scoreboard players enable @a MCT

# Make sure every player has a valid server opt-in (default 0 = sync)
execute as @a unless score @s mct_server_optin matches 0..1 run scoreboard players set @s mct_server_optin 0

# Quick Donation Trigger (trigger donation)
execute as @a[scores={mct_donation=1..,mct_server_optin=0}] run dialog show @s mct:donation
execute as @a[scores={mct_donation=1..,mct_server_optin=1}] run dialog show @s mct:donation_split
scoreboard players reset @a mct_donation
scoreboard players enable @a mct_donation

# Donation Math Triggers
execute as @a[scores={mct_dono_add=1..}] run scoreboard players set #dono_location mct_const 0
execute as @a[scores={mct_dono_add=1..}] run function mct:donos/dono_add
scoreboard players enable @a mct_dono_add
execute as @a[scores={mct_dono_add_server=1..}] run function mct:donos/set_add_on_server
execute as @a[scores={mct_dono_add_elsewhere=1..}] run function mct:donos/set_add_elsewhere
scoreboard players reset @a mct_dono_add_server
scoreboard players reset @a mct_dono_add_elsewhere
scoreboard players enable @a mct_dono_add_server
scoreboard players enable @a mct_dono_add_elsewhere

execute as @a[scores={mct_dono_remove=1..}] run scoreboard players set #dono_location mct_const 0
execute as @a[scores={mct_dono_remove=1..}] run function mct:donos/dono_remove
scoreboard players enable @a mct_dono_remove
execute as @a[scores={mct_dono_remove_server=1..}] run function mct:donos/set_remove_on_server
execute as @a[scores={mct_dono_remove_elsewhere=1..}] run function mct:donos/set_remove_elsewhere
scoreboard players reset @a mct_dono_remove_server
scoreboard players reset @a mct_dono_remove_elsewhere
scoreboard players enable @a mct_dono_remove_server
scoreboard players enable @a mct_dono_remove_elsewhere

execute as @a[scores={mct_dono_undo=1..}] run function mct:donos/dono_undo
scoreboard players reset @a mct_dono_undo
scoreboard players enable @a mct_dono_undo

# Onboarding: Claim Slot (1..16)
execute as @a[scores={mct_claim=1..16}] run function mct:onboarding/claim_slot
scoreboard players reset @a mct_claim
scoreboard players enable @a mct_claim

# Book Actions (1 = Give Template Book, 2 = Import/Update from Held Book)
execute as @a[scores={mct_book=1}] run function mct:books/give_template
execute as @a[scores={mct_book=2}] run function mct:books/import_held
scoreboard players reset @a mct_book
scoreboard players enable @a mct_book

# Milestones (1 = Open Dynamic Picker, 2.. = Select Milestone Index)
execute as @a[scores={milestones=1}] run function mct:milestones/open_picker
execute as @a[scores={milestones=2..}] run function mct:milestones/select_milestone
scoreboard players reset @a milestones
scoreboard players enable @a milestones

# Toggle Campaign Goal vs Stretch Goal on Sidebar
execute as @a[scores={mct_goal_mode=1..}] run function mct:milestones/toggle_goal_mode
scoreboard players reset @a mct_goal_mode
scoreboard players enable @a mct_goal_mode

# Server Total vs Personal Total Triggers
execute as @a[scores={mct_server_total=1}] run scoreboard players set @s mct_server_optin 1
execute as @a[scores={mct_server_total=2}] run scoreboard players set @s mct_server_optin 0
execute as @a[scores={mct_server_total=1..},tag=mct_active] run function mct:donos/update_personal_display
execute as @a[scores={mct_server_total=1}] run tellraw @s [{"text":"<MCT> ","color":"aqua"},{"text":"Split Totals on: ","color":"yellow"},{"text":"choose Include Group or Just My Total for each donation.","color":"white"}]
execute as @a[scores={mct_server_total=2}] run tellraw @s [{"text":"<MCT> ","color":"aqua"},{"text":"Sync Totals on: ","color":"yellow"},{"text":"every donation also counts toward the group total.","color":"white"}]
scoreboard players reset @a mct_server_total
scoreboard players enable @a mct_server_total

# Display View Triggers (1 = Personal Display, 2 = Global Display, 3 = Hide Your Display)
execute as @a[scores={mct_view=1}] run function mct:boards/view_personal
execute as @a[scores={mct_view=2}] run function mct:boards/view_global
execute as @a[scores={mct_view=3}] run function mct:boards/view_hidden
scoreboard players reset @a mct_view
scoreboard players enable @a mct_view

# Leave Team / Free Slot
execute as @a[scores={mct_leave=1..}] run function mct:onboarding/leave_slot
scoreboard players reset @a mct_leave
scoreboard players enable @a mct_leave

# Solo Settings (1 = Show Global Sidebar, 2 = Hide Global Sidebar, 3 = Keep Group Mode, 4 = Switch to Solo Mode)
execute as @a[scores={mct_solo=1}] run function mct:boards/show_global_sidebar
execute as @a[scores={mct_solo=2}] run function mct:boards/hide_global_sidebar
execute as @a[scores={mct_solo=3}] run function mct:admin/keep_group_mode
execute as @a[scores={mct_solo=4}] run function mct:admin/unlock_to_solo_mode
scoreboard players reset @a mct_solo
scoreboard players enable @a mct_solo

# Admin Menu & Actions (Admin tag only)
execute as @a[tag=mct_grant_group_config,scores={mct_admin=1}] run dialog show @s mct:group_menu
execute as @a[tag=mct_grant_group_config,scores={mct_admin=2}] run function mct:admin/import_group_book
execute as @a[tag=mct_grant_group_config,scores={mct_admin=3}] run function mct:admin/open_group_picker
execute as @a[tag=mct_grant_group_config,scores={mct_admin=4}] run function mct:admin/toggle_group_goal
execute as @a[tag=mct_grant_group_config,scores={mct_admin=6}] run function mct:admin/give_group_book
execute as @a[tag=mct_grant_group_config,scores={mct_admin=8}] run function mct:admin/randomize_colors
execute as @a[tag=mct_grant_group_config,scores={mct_admin=9}] run function mct:admin/confirm_lock_and_give_book
execute as @a[tag=mct_grant_group_config,scores={mct_admin=10}] run function mct:admin/keep_group_mode
execute as @a[tag=mct_grant_group_config,scores={mct_admin=11}] run function mct:admin/unlock_to_solo_mode
execute as @a[tag=mct_grant_group_config,scores={mct_admin=12}] run function mct:admin/setup_solo
execute as @a[tag=mct_grant_group_config,scores={mct_admin=13}] run function mct:admin/setup_group_individual
execute as @a[tag=mct_grant_group_config,scores={mct_admin=14}] run function mct:admin/setup_group_only
execute as @a[tag=mct_grant_group_config,scores={mct_admin=101..116}] run function mct:admin/free_slot
execute as @a[tag=mct_grant_group_config,scores={mct_admin=199}] run function mct:admin/clear_all_colors
execute as @a[tag=mct_grant_group_config,scores={mct_admin=200..}] run function mct:admin/select_group_milestone
scoreboard players reset @a mct_admin
scoreboard players enable @a[tag=mct_grant_group_config] mct_admin

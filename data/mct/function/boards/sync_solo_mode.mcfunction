# Count active claimed slots
scoreboard players set #active_count mct_const 0
scoreboard players set #chk_i mct_const 0
function mct:boards/count_slots_loop

# 1. If 2+ active fundraisers -> Always Group Mode & show global sidebar
execute if score #active_count mct_const matches 2.. run scoreboard players set #is_group_mode mct_const 1
execute if score #active_count mct_const matches 2.. run scoreboard players set #hide_global mct_const 0
execute if score #active_count mct_const matches 2.. run scoreboard objectives setdisplay sidebar mct_global
execute if score #active_count mct_const matches 2.. if score .Header mct_global matches 80 run scoreboard players display name .Header mct_global {"text":"GROUP MILESTONES","color":"gold"}

# 2. If dropping from 2+ players down to 1 -> lock Group Mode temporarily and ask whether to switch to Solo Mode
execute if score #active_count mct_const matches 1 if score #prev_active_count mct_const matches 2.. run scoreboard players set #group_locked mct_const 1
execute if score #active_count mct_const matches 1 if score #prev_active_count mct_const matches 2.. run tellraw @a[tag=mct_active] [{"text":"<MCT> ","color":"aqua"},{"text":"Only 1 fundraiser remains. Would you like to keep Group Mode active or switch to Solo Mode?\n","color":"white"},{"text":"[Keep Group Mode]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"/trigger mct_solo set 3"}},{"text":"  ","color":"white"},{"text":"[Switch to Solo Mode]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"/trigger mct_solo set 4"}}]

# 3. If 0 or 1 active fundraisers AND #group_locked = 1 -> Stay in Group Mode
execute if score #active_count mct_const matches ..1 if score #group_locked mct_const matches 1 run scoreboard players set #is_group_mode mct_const 1
execute if score #active_count mct_const matches ..1 if score #group_locked mct_const matches 1 if score .Header mct_global matches 80 run scoreboard players display name .Header mct_global {"text":"GROUP MILESTONES","color":"gold"}

# 4. If 0 or 1 active fundraisers AND NOT locked -> Solo Mode ("MILESTONES")
execute if score #active_count mct_const matches ..1 unless score #group_locked mct_const matches 1 run scoreboard players set #is_group_mode mct_const 0
execute if score #active_count mct_const matches ..1 unless score #group_locked mct_const matches 1 if score .Header mct_global matches 80 run scoreboard players display name .Header mct_global {"text":"MILESTONES","color":"gold"}

# When exactly 1 solo fundraiser joins (or remains) -> mirror data & hide global sidebar by default
execute if score #active_count mct_const matches 1 unless score #group_locked mct_const matches 1 run function mct:boards/mirror_solo_to_global
execute if score #active_count mct_const matches 1 unless score #group_locked mct_const matches 1 unless score #prev_active_count mct_const matches 1 run scoreboard players set #hide_global mct_const 1
execute if score #active_count mct_const matches 1 unless score #group_locked mct_const matches 1 if score #hide_global mct_const matches 1 run scoreboard objectives setdisplay sidebar

# Save count for next comparison & refresh displays
scoreboard players operation #prev_active_count mct_const = #active_count mct_const
function mct:donos/update_group_display
function mct:boards/refresh_all_personal_totals

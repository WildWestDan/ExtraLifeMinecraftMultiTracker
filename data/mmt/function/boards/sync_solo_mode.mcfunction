# Count active claimed slots
scoreboard players set #active_count mmt_const 0
scoreboard players set #chk_i mmt_const 0
function mmt:boards/count_slots_loop

# 1. If 2+ active fundraisers -> Always Group Mode & show global sidebar
execute if score #active_count mmt_const matches 2.. run scoreboard players set #is_group_mode mmt_const 1
execute if score #active_count mmt_const matches 2.. run scoreboard players set #hide_global mmt_const 0
execute if score #active_count mmt_const matches 2.. run scoreboard objectives setdisplay sidebar mmt_global
execute if score #active_count mmt_const matches 2.. if score .Header mmt_global matches 80 run scoreboard players display name .Header mmt_global {"text":"GROUP MILESTONES","color":"gold"}

# 2. If dropping from 2+ players down to 1 -> lock Group Mode temporarily and ask whether to switch to Solo Mode
execute if score #active_count mmt_const matches 1 if score #prev_active_count mmt_const matches 2.. run scoreboard players set #group_locked mmt_const 1
execute if score #active_count mmt_const matches 1 if score #prev_active_count mmt_const matches 2.. run tellraw @a[tag=mmt_active] [{"text":"<Extra Life MMT> ","color":"aqua"},{"text":"Only 1 fundraiser remains. Would you like to keep Group Mode active or switch to Solo Mode?\n","color":"white"},{"text":"[Keep Group Mode]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"/trigger mmt_solo set 3"}},{"text":"  ","color":"white"},{"text":"[Switch to Solo Mode]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"/trigger mmt_solo set 4"}}]

# 3. If 0 or 1 active fundraisers AND #group_locked = 1 -> Stay in Group Mode
execute if score #active_count mmt_const matches ..1 if score #group_locked mmt_const matches 1 run scoreboard players set #is_group_mode mmt_const 1
execute if score #active_count mmt_const matches ..1 if score #group_locked mmt_const matches 1 if score .Header mmt_global matches 80 run scoreboard players display name .Header mmt_global {"text":"GROUP MILESTONES","color":"gold"}

# 4. If 0 or 1 active fundraisers AND NOT locked -> Solo Mode ("MILESTONES")
execute if score #active_count mmt_const matches ..1 unless score #group_locked mmt_const matches 1 run scoreboard players set #is_group_mode mmt_const 0
execute if score #active_count mmt_const matches ..1 unless score #group_locked mmt_const matches 1 if score .Header mmt_global matches 80 run scoreboard players display name .Header mmt_global {"text":"MILESTONES","color":"gold"}

# When exactly 1 solo fundraiser joins (or remains) -> mirror data & hide global sidebar by default
execute if score #active_count mmt_const matches 1 unless score #group_locked mmt_const matches 1 run function mmt:boards/mirror_solo_to_global
execute if score #active_count mmt_const matches 1 unless score #group_locked mmt_const matches 1 unless score #prev_active_count mmt_const matches 1 run scoreboard players set #hide_global mmt_const 1
execute if score #active_count mmt_const matches 1 unless score #group_locked mmt_const matches 1 if score #hide_global mmt_const matches 1 run scoreboard objectives setdisplay sidebar

# Save count for next comparison & refresh displays
scoreboard players operation #prev_active_count mmt_const = #active_count mmt_const
function mmt:donos/update_group_display
function mmt:boards/refresh_all_personal_totals

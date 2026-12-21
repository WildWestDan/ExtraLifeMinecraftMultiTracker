$execute store result score #ms_len mct_const run data get storage mct:players p$(id).milestones

# Reset all 3 milestone slots on mct_p$(id)
$scoreboard players reset .Line1 mct_p$(id)
$scoreboard players reset .Line2 mct_p$(id)
$scoreboard players reset .Line3 mct_p$(id)

# If 0 milestones are saved -> update goal, hide .Spacer1, .Header, and .Spacer2, mirror if solo, then exit
execute if score #ms_len mct_const matches 0 run function mct:boards/update_personal_goal with storage mct:temp sel
$execute if score #ms_len mct_const matches 0 run scoreboard players reset .Spacer1 mct_p$(id)
$execute if score #ms_len mct_const matches 0 run scoreboard players reset .Header mct_p$(id)
$execute if score #ms_len mct_const matches 0 run scoreboard players reset .Spacer2 mct_p$(id)
execute if score #ms_len mct_const matches 0 if score #is_group_mode mct_const matches 0 run function mct:boards/mirror_solo_to_global
execute if score #ms_len mct_const matches 0 run return 0

# Otherwise restore .Spacer1 and .Header
$scoreboard players set .Spacer1 mct_p$(id) 90
$scoreboard players display numberformat .Spacer1 mct_p$(id) blank
$scoreboard players display name .Spacer1 mct_p$(id) {"text":"-----------------------","color":"gray"}

$scoreboard players set .Header mct_p$(id) 80
$scoreboard players display numberformat .Header mct_p$(id) blank
$scoreboard players display name .Header mct_p$(id) {"text":"MY MILESTONES","color":"gold"}

# Stop if index is negative
execute if score #sel_idx mct_const matches ..-1 run return 0

# Slot 1
execute if score #sel_idx mct_const < #ms_len mct_const store result storage mct:temp sel.idx int 1 run scoreboard players get #sel_idx mct_const
execute if score #sel_idx mct_const < #ms_len mct_const run data modify storage mct:temp sel.slot set value ".Line1"
execute if score #sel_idx mct_const < #ms_len mct_const run data modify storage mct:temp sel.score set value 70
execute if score #sel_idx mct_const < #ms_len mct_const run function mct:milestones/apply_personal_slot with storage mct:temp sel
execute if score #sel_idx mct_const < #ms_len mct_const run function mct:milestones/auto_check_goal with storage mct:temp sel

# Refresh Goal/Stretch Line
function mct:boards/update_personal_goal with storage mct:temp sel

# Slot 2
scoreboard players add #sel_idx mct_const 1
execute if score #sel_idx mct_const < #ms_len mct_const store result storage mct:temp sel.idx int 1 run scoreboard players get #sel_idx mct_const
execute if score #sel_idx mct_const < #ms_len mct_const run data modify storage mct:temp sel.slot set value ".Line2"
execute if score #sel_idx mct_const < #ms_len mct_const run data modify storage mct:temp sel.score set value 60
execute if score #sel_idx mct_const < #ms_len mct_const run function mct:milestones/apply_personal_slot with storage mct:temp sel

# Slot 3
scoreboard players add #sel_idx mct_const 1
execute if score #sel_idx mct_const < #ms_len mct_const store result storage mct:temp sel.idx int 1 run scoreboard players get #sel_idx mct_const
execute if score #sel_idx mct_const < #ms_len mct_const run data modify storage mct:temp sel.slot set value ".Line3"
execute if score #sel_idx mct_const < #ms_len mct_const run data modify storage mct:temp sel.score set value 50
execute if score #sel_idx mct_const < #ms_len mct_const run function mct:milestones/apply_personal_slot with storage mct:temp sel

# Mirror if solo
execute if score #is_group_mode mct_const matches 0 run function mct:boards/mirror_solo_to_global
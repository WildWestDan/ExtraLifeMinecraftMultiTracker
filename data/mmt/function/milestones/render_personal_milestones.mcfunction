$execute store result score #ms_len mmt_const run data get storage mmt:players p$(id).milestones

# Reset all 3 milestone slots on mmt_p$(id)
$scoreboard players reset .Line1 mmt_p$(id)
$scoreboard players reset .Line2 mmt_p$(id)
$scoreboard players reset .Line3 mmt_p$(id)

# If 0 milestones are saved -> update goal, hide .Spacer1, .Header, and .Spacer2, mirror if solo, then exit
execute if score #ms_len mmt_const matches 0 run function mmt:boards/update_personal_goal with storage mmt:temp sel
$execute if score #ms_len mmt_const matches 0 run scoreboard players reset .Spacer1 mmt_p$(id)
$execute if score #ms_len mmt_const matches 0 run scoreboard players reset .Header mmt_p$(id)
$execute if score #ms_len mmt_const matches 0 run scoreboard players reset .Spacer2 mmt_p$(id)
execute if score #ms_len mmt_const matches 0 if score #is_group_mode mmt_const matches 0 run function mmt:boards/mirror_solo_to_global
execute if score #ms_len mmt_const matches 0 run return 0

# Otherwise restore .Spacer1 and .Header
$scoreboard players set .Spacer1 mmt_p$(id) 90
$scoreboard players display numberformat .Spacer1 mmt_p$(id) blank
$scoreboard players display name .Spacer1 mmt_p$(id) {"text":"-----------------------","color":"gray"}

$scoreboard players set .Header mmt_p$(id) 80
$scoreboard players display numberformat .Header mmt_p$(id) blank
$scoreboard players display name .Header mmt_p$(id) {"text":"MY MILESTONES","color":"gold"}

# Stop if index is negative
execute if score #sel_idx mmt_const matches ..-1 run return 0

# Slot 1
execute if score #sel_idx mmt_const < #ms_len mmt_const store result storage mmt:temp sel.idx int 1 run scoreboard players get #sel_idx mmt_const
execute if score #sel_idx mmt_const < #ms_len mmt_const run data modify storage mmt:temp sel.slot set value ".Line1"
execute if score #sel_idx mmt_const < #ms_len mmt_const run data modify storage mmt:temp sel.score set value 70
execute if score #sel_idx mmt_const < #ms_len mmt_const run function mmt:milestones/apply_personal_slot with storage mmt:temp sel
execute if score #sel_idx mmt_const < #ms_len mmt_const run function mmt:milestones/auto_check_goal with storage mmt:temp sel

# Refresh Goal/Stretch Line
function mmt:boards/update_personal_goal with storage mmt:temp sel

# Slot 2
scoreboard players add #sel_idx mmt_const 1
execute if score #sel_idx mmt_const < #ms_len mmt_const store result storage mmt:temp sel.idx int 1 run scoreboard players get #sel_idx mmt_const
execute if score #sel_idx mmt_const < #ms_len mmt_const run data modify storage mmt:temp sel.slot set value ".Line2"
execute if score #sel_idx mmt_const < #ms_len mmt_const run data modify storage mmt:temp sel.score set value 60
execute if score #sel_idx mmt_const < #ms_len mmt_const run function mmt:milestones/apply_personal_slot with storage mmt:temp sel

# Slot 3
scoreboard players add #sel_idx mmt_const 1
execute if score #sel_idx mmt_const < #ms_len mmt_const store result storage mmt:temp sel.idx int 1 run scoreboard players get #sel_idx mmt_const
execute if score #sel_idx mmt_const < #ms_len mmt_const run data modify storage mmt:temp sel.slot set value ".Line3"
execute if score #sel_idx mmt_const < #ms_len mmt_const run data modify storage mmt:temp sel.score set value 50
execute if score #sel_idx mmt_const < #ms_len mmt_const run function mmt:milestones/apply_personal_slot with storage mmt:temp sel

# Mirror if solo
execute if score #is_group_mode mmt_const matches 0 run function mmt:boards/mirror_solo_to_global
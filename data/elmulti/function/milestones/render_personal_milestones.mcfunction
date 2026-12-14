$execute store result score #ms_len elmulti_const run data get storage elmulti:players p$(id).milestones

# Reset all 3 slots on elmulti_p$(id)
$scoreboard players reset .Line1 elmulti_p$(id)
$scoreboard players reset .Line2 elmulti_p$(id)
$scoreboard players reset .Line3 elmulti_p$(id)

# Slot 1
execute if score #sel_idx elmulti_const < #ms_len elmulti_const store result storage elmulti:temp sel.idx int 1 run scoreboard players get #sel_idx elmulti_const
execute if score #sel_idx elmulti_const < #ms_len elmulti_const run data modify storage elmulti:temp sel.slot set value ".Line1"
execute if score #sel_idx elmulti_const < #ms_len elmulti_const run data modify storage elmulti:temp sel.score set value 70
execute if score #sel_idx elmulti_const < #ms_len elmulti_const run function elmulti:milestones/apply_personal_slot with storage elmulti:temp sel

# Slot 2
scoreboard players add #sel_idx elmulti_const 1
execute if score #sel_idx elmulti_const < #ms_len elmulti_const store result storage elmulti:temp sel.idx int 1 run scoreboard players get #sel_idx elmulti_const
execute if score #sel_idx elmulti_const < #ms_len elmulti_const run data modify storage elmulti:temp sel.slot set value ".Line2"
execute if score #sel_idx elmulti_const < #ms_len elmulti_const run data modify storage elmulti:temp sel.score set value 60
execute if score #sel_idx elmulti_const < #ms_len elmulti_const run function elmulti:milestones/apply_personal_slot with storage elmulti:temp sel

# Slot 3
scoreboard players add #sel_idx elmulti_const 1
execute if score #sel_idx elmulti_const < #ms_len elmulti_const store result storage elmulti:temp sel.idx int 1 run scoreboard players get #sel_idx elmulti_const
execute if score #sel_idx elmulti_const < #ms_len elmulti_const run data modify storage elmulti:temp sel.slot set value ".Line3"
execute if score #sel_idx elmulti_const < #ms_len elmulti_const run data modify storage elmulti:temp sel.score set value 50
execute if score #sel_idx elmulti_const < #ms_len elmulti_const run function elmulti:milestones/apply_personal_slot with storage elmulti:temp sel

# Refresh Goal Line
function elmulti:boards/update_personal_goal with storage elmulti:temp sel
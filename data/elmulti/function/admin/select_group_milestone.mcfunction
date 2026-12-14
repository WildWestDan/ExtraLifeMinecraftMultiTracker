execute store result score #ms_len elmulti_const run data get storage elmulti:global data.milestones
scoreboard players operation #sel_idx elmulti_const = @s elmulti_admin
scoreboard players remove #sel_idx elmulti_const 200

scoreboard players reset .Line1 elmulti_global
scoreboard players reset .Line2 elmulti_global
scoreboard players reset .Line3 elmulti_global

function elmulti:admin/update_group_goal

# Stop if index is negative or list is empty
execute if score #sel_idx elmulti_const matches ..-1 run return 0
execute if score #ms_len elmulti_const matches 0 run return 0

# Slot 1
execute if score #sel_idx elmulti_const < #ms_len elmulti_const store result storage elmulti:temp gsel.idx int 1 run scoreboard players get #sel_idx elmulti_const
execute if score #sel_idx elmulti_const < #ms_len elmulti_const run data modify storage elmulti:temp gsel.slot set value ".Line1"
execute if score #sel_idx elmulti_const < #ms_len elmulti_const run data modify storage elmulti:temp gsel.score set value 70
execute if score #sel_idx elmulti_const < #ms_len elmulti_const run function elmulti:admin/apply_group_slot with storage elmulti:temp gsel

# Refresh Goal/Stretch Line
function elmulti:admin/auto_check_group_goal with storage elmulti:temp gsel
function elmulti:admin/update_group_goal

# Slot 2
scoreboard players add #sel_idx elmulti_const 1
execute if score #sel_idx elmulti_const < #ms_len elmulti_const store result storage elmulti:temp gsel.idx int 1 run scoreboard players get #sel_idx elmulti_const
execute if score #sel_idx elmulti_const < #ms_len elmulti_const run data modify storage elmulti:temp gsel.slot set value ".Line2"
execute if score #sel_idx elmulti_const < #ms_len elmulti_const run data modify storage elmulti:temp gsel.score set value 60
execute if score #sel_idx elmulti_const < #ms_len elmulti_const run function elmulti:admin/apply_group_slot with storage elmulti:temp gsel

# Slot 3
scoreboard players add #sel_idx elmulti_const 1
execute if score #sel_idx elmulti_const < #ms_len elmulti_const store result storage elmulti:temp gsel.idx int 1 run scoreboard players get #sel_idx elmulti_const
execute if score #sel_idx elmulti_const < #ms_len elmulti_const run data modify storage elmulti:temp gsel.slot set value ".Line3"
execute if score #sel_idx elmulti_const < #ms_len elmulti_const run data modify storage elmulti:temp gsel.score set value 50
execute if score #sel_idx elmulti_const < #ms_len elmulti_const run function elmulti:admin/apply_group_slot with storage elmulti:temp gsel
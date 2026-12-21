execute store result score #ms_len mct_const run data get storage mct:global data.milestones
scoreboard players operation #sel_idx mct_const = @s mct_admin
scoreboard players remove #sel_idx mct_const 200

scoreboard players reset .Line1 mct_global
scoreboard players reset .Line2 mct_global
scoreboard players reset .Line3 mct_global

# If 0 milestones are saved -> update goal, hide .Spacer1, .Header, and .Spacer2, then exit
execute if score #ms_len mct_const matches 0 run function mct:admin/update_group_goal
execute if score #ms_len mct_const matches 0 run scoreboard players reset .Spacer1 mct_global
execute if score #ms_len mct_const matches 0 run scoreboard players reset .Header mct_global
execute if score #ms_len mct_const matches 0 run scoreboard players reset .Spacer2 mct_global
execute if score #ms_len mct_const matches 0 run return 0

# Otherwise restore .Spacer1 and .Header
scoreboard players set .Spacer1 mct_global 90
scoreboard players display numberformat .Spacer1 mct_global blank
scoreboard players display name .Spacer1 mct_global {"text":"-----------------------","color":"gray"}

scoreboard players set .Header mct_global 80
scoreboard players display numberformat .Header mct_global blank
execute if score #is_group_mode mct_const matches 0 run scoreboard players display name .Header mct_global {"text":"MILESTONES","color":"gold"}
execute if score #is_group_mode mct_const matches 1 run scoreboard players display name .Header mct_global {"text":"GROUP MILESTONES","color":"gold"}

# Stop if index is negative
execute if score #sel_idx mct_const matches ..-1 run return 0

# Slot 1
execute if score #sel_idx mct_const < #ms_len mct_const store result storage mct:temp gsel.idx int 1 run scoreboard players get #sel_idx mct_const
execute if score #sel_idx mct_const < #ms_len mct_const run data modify storage mct:temp gsel.slot set value ".Line1"
execute if score #sel_idx mct_const < #ms_len mct_const run data modify storage mct:temp gsel.score set value 70
execute if score #sel_idx mct_const < #ms_len mct_const run function mct:admin/apply_group_slot with storage mct:temp gsel
execute if score #sel_idx mct_const < #ms_len mct_const run function mct:admin/auto_check_group_goal with storage mct:temp gsel

# Refresh Goal/Stretch Line
function mct:admin/update_group_goal

# Slot 2
scoreboard players add #sel_idx mct_const 1
execute if score #sel_idx mct_const < #ms_len mct_const store result storage mct:temp gsel.idx int 1 run scoreboard players get #sel_idx mct_const
execute if score #sel_idx mct_const < #ms_len mct_const run data modify storage mct:temp gsel.slot set value ".Line2"
execute if score #sel_idx mct_const < #ms_len mct_const run data modify storage mct:temp gsel.score set value 60
execute if score #sel_idx mct_const < #ms_len mct_const run function mct:admin/apply_group_slot with storage mct:temp gsel

# Slot 3
scoreboard players add #sel_idx mct_const 1
execute if score #sel_idx mct_const < #ms_len mct_const store result storage mct:temp gsel.idx int 1 run scoreboard players get #sel_idx mct_const
execute if score #sel_idx mct_const < #ms_len mct_const run data modify storage mct:temp gsel.slot set value ".Line3"
execute if score #sel_idx mct_const < #ms_len mct_const run data modify storage mct:temp gsel.score set value 50
execute if score #sel_idx mct_const < #ms_len mct_const run function mct:admin/apply_group_slot with storage mct:temp gsel

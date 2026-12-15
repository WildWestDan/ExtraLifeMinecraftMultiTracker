execute store result score #ms_len mmt_const run data get storage mmt:global data.milestones
scoreboard players operation #sel_idx mmt_const = @s mmt_admin
scoreboard players remove #sel_idx mmt_const 200

scoreboard players reset .Line1 mmt_global
scoreboard players reset .Line2 mmt_global
scoreboard players reset .Line3 mmt_global

# If 0 milestones are saved -> update goal, hide .Spacer1, .Header, and .Spacer2, then exit
execute if score #ms_len mmt_const matches 0 run function mmt:admin/update_group_goal
execute if score #ms_len mmt_const matches 0 run scoreboard players reset .Spacer1 mmt_global
execute if score #ms_len mmt_const matches 0 run scoreboard players reset .Header mmt_global
execute if score #ms_len mmt_const matches 0 run scoreboard players reset .Spacer2 mmt_global
execute if score #ms_len mmt_const matches 0 run return 0

# Otherwise restore .Spacer1 and .Header
scoreboard players set .Spacer1 mmt_global 90
scoreboard players display numberformat .Spacer1 mmt_global blank
scoreboard players display name .Spacer1 mmt_global {"text":"-----------------------","color":"gray"}

scoreboard players set .Header mmt_global 80
scoreboard players display numberformat .Header mmt_global blank
execute if score #is_group_mode mmt_const matches 0 run scoreboard players display name .Header mmt_global {"text":"MILESTONES","color":"gold"}
execute if score #is_group_mode mmt_const matches 1 run scoreboard players display name .Header mmt_global {"text":"GROUP MILESTONES","color":"gold"}

# Stop if index is negative
execute if score #sel_idx mmt_const matches ..-1 run return 0

# Slot 1
execute if score #sel_idx mmt_const < #ms_len mmt_const store result storage mmt:temp gsel.idx int 1 run scoreboard players get #sel_idx mmt_const
execute if score #sel_idx mmt_const < #ms_len mmt_const run data modify storage mmt:temp gsel.slot set value ".Line1"
execute if score #sel_idx mmt_const < #ms_len mmt_const run data modify storage mmt:temp gsel.score set value 70
execute if score #sel_idx mmt_const < #ms_len mmt_const run function mmt:admin/apply_group_slot with storage mmt:temp gsel
execute if score #sel_idx mmt_const < #ms_len mmt_const run function mmt:admin/auto_check_group_goal with storage mmt:temp gsel

# Refresh Goal/Stretch Line
function mmt:admin/update_group_goal

# Slot 2
scoreboard players add #sel_idx mmt_const 1
execute if score #sel_idx mmt_const < #ms_len mmt_const store result storage mmt:temp gsel.idx int 1 run scoreboard players get #sel_idx mmt_const
execute if score #sel_idx mmt_const < #ms_len mmt_const run data modify storage mmt:temp gsel.slot set value ".Line2"
execute if score #sel_idx mmt_const < #ms_len mmt_const run data modify storage mmt:temp gsel.score set value 60
execute if score #sel_idx mmt_const < #ms_len mmt_const run function mmt:admin/apply_group_slot with storage mmt:temp gsel

# Slot 3
scoreboard players add #sel_idx mmt_const 1
execute if score #sel_idx mmt_const < #ms_len mmt_const store result storage mmt:temp gsel.idx int 1 run scoreboard players get #sel_idx mmt_const
execute if score #sel_idx mmt_const < #ms_len mmt_const run data modify storage mmt:temp gsel.slot set value ".Line3"
execute if score #sel_idx mmt_const < #ms_len mmt_const run data modify storage mmt:temp gsel.score set value 50
execute if score #sel_idx mmt_const < #ms_len mmt_const run function mmt:admin/apply_group_slot with storage mmt:temp gsel

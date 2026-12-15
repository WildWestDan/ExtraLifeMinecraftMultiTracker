# Solo Mode vs Group Mode labels
execute if score #is_group_mode mmt_const matches 0 if data storage mmt:global data{goal_mode:"campaign"} run data modify storage mmt:temp ggoal.label set value " - Campaign Goal"
execute if score #is_group_mode mmt_const matches 0 if data storage mmt:global data{goal_mode:"stretch"} run data modify storage mmt:temp ggoal.label set value " - Stretch Goal"

execute if score #is_group_mode mmt_const matches 1 if data storage mmt:global data{goal_mode:"campaign"} run data modify storage mmt:temp ggoal.label set value " - Group Goal"
execute if score #is_group_mode mmt_const matches 1 if data storage mmt:global data{goal_mode:"stretch"} run data modify storage mmt:temp ggoal.label set value " - Group Stretch"

# Copy the goal value
execute if data storage mmt:global data{goal_mode:"campaign"} run data modify storage mmt:temp ggoal.val set from storage mmt:global data.campaign_goal
execute if data storage mmt:global data{goal_mode:"stretch"} run data modify storage mmt:temp ggoal.val set from storage mmt:global data.stretch_goal

# Hide .Goal and .Spacer2 if goal is empty or "Not Set"
execute if data storage mmt:temp ggoal{val:"Not Set"} run scoreboard players reset .Goal mmt_global
execute if data storage mmt:temp ggoal{val:"Not Set"} run scoreboard players reset .Spacer2 mmt_global
execute if data storage mmt:temp ggoal{val:"Not Set"} run return 0

execute if data storage mmt:temp ggoal{val:""} run scoreboard players reset .Goal mmt_global
execute if data storage mmt:temp ggoal{val:""} run scoreboard players reset .Spacer2 mmt_global
execute if data storage mmt:temp ggoal{val:""} run return 0

# Check how many group milestones are saved
execute store result score #ms_len mmt_const run data get storage mmt:global data.milestones

# Show .Spacer2 ONLY if 1+ milestones exist; otherwise keep it hidden
execute if score #ms_len mmt_const matches 0 run scoreboard players reset .Spacer2 mmt_global
execute if score #ms_len mmt_const matches 1.. run scoreboard players set .Spacer2 mmt_global 20
execute if score #ms_len mmt_const matches 1.. run scoreboard players display numberformat .Spacer2 mmt_global blank
execute if score #ms_len mmt_const matches 1.. run scoreboard players display name .Spacer2 mmt_global {"text":"-----------------------","color":"gray"}

# Write .Goal
scoreboard players set .Goal mmt_global 10
function mmt:admin/write_group_goal with storage mmt:temp ggoal

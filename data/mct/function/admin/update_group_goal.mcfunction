# Solo Mode vs Group Mode labels
execute if score #is_group_mode mct_const matches 0 if data storage mct:global data{goal_mode:"campaign"} run data modify storage mct:temp ggoal.label set value " - Campaign Goal"
execute if score #is_group_mode mct_const matches 0 if data storage mct:global data{goal_mode:"stretch"} run data modify storage mct:temp ggoal.label set value " - Stretch Goal"

execute if score #is_group_mode mct_const matches 1 if data storage mct:global data{goal_mode:"campaign"} run data modify storage mct:temp ggoal.label set value " - Group Goal"
execute if score #is_group_mode mct_const matches 1 if data storage mct:global data{goal_mode:"stretch"} run data modify storage mct:temp ggoal.label set value " - Stretch Goal"

# Copy the goal value
execute if data storage mct:global data{goal_mode:"campaign"} run data modify storage mct:temp ggoal.val set from storage mct:global data.campaign_goal
execute if data storage mct:global data{goal_mode:"stretch"} run data modify storage mct:temp ggoal.val set from storage mct:global data.stretch_goal

# Hide .Goal and .Spacer2 if goal is empty or "Not Set"
execute if data storage mct:temp ggoal{val:"Not Set"} run scoreboard players reset .Goal mct_global
execute if data storage mct:temp ggoal{val:"Not Set"} run scoreboard players reset .Spacer2 mct_global
execute if data storage mct:temp ggoal{val:"Not Set"} run return 0

execute if data storage mct:temp ggoal{val:""} run scoreboard players reset .Goal mct_global
execute if data storage mct:temp ggoal{val:""} run scoreboard players reset .Spacer2 mct_global
execute if data storage mct:temp ggoal{val:""} run return 0

# Check how many group milestones are saved
execute store result score #ms_len mct_const run data get storage mct:global data.milestones

# Show .Spacer2 ONLY if 1+ milestones exist; otherwise keep it hidden
execute if score #ms_len mct_const matches 0 run scoreboard players reset .Spacer2 mct_global
execute if score #ms_len mct_const matches 1.. run scoreboard players set .Spacer2 mct_global 20
execute if score #ms_len mct_const matches 1.. run scoreboard players display numberformat .Spacer2 mct_global blank
execute if score #ms_len mct_const matches 1.. run scoreboard players display name .Spacer2 mct_global {"text":"-----------------------","color":"gray"}

# Write .Goal
scoreboard players set .Goal mct_global 10
function mct:admin/write_group_goal with storage mct:temp ggoal

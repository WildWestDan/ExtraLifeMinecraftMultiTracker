# Solo Mode vs Group Mode labels
execute if score #is_group_mode elmulti_const matches 0 if data storage elmulti:global data{goal_mode:"campaign"} run data modify storage elmulti:temp ggoal.label set value "Campaign Goal: "
execute if score #is_group_mode elmulti_const matches 0 if data storage elmulti:global data{goal_mode:"stretch"} run data modify storage elmulti:temp ggoal.label set value "Stretch Goal: "

execute if score #is_group_mode elmulti_const matches 1 if data storage elmulti:global data{goal_mode:"campaign"} run data modify storage elmulti:temp ggoal.label set value "Group Goal: "
execute if score #is_group_mode elmulti_const matches 1 if data storage elmulti:global data{goal_mode:"stretch"} run data modify storage elmulti:temp ggoal.label set value "Group Stretch: "

# Copy the goal value
execute if data storage elmulti:global data{goal_mode:"campaign"} run data modify storage elmulti:temp ggoal.val set from storage elmulti:global data.campaign_goal
execute if data storage elmulti:global data{goal_mode:"stretch"} run data modify storage elmulti:temp ggoal.val set from storage elmulti:global data.stretch_goal

# Hide .Goal and .Spacer2 if goal is empty or "Not Set"
execute if data storage elmulti:temp ggoal{val:"Not Set"} run scoreboard players reset .Goal elmulti_global
execute if data storage elmulti:temp ggoal{val:"Not Set"} run scoreboard players reset .Spacer2 elmulti_global
execute if data storage elmulti:temp ggoal{val:"Not Set"} run return 0

execute if data storage elmulti:temp ggoal{val:""} run scoreboard players reset .Goal elmulti_global
execute if data storage elmulti:temp ggoal{val:""} run scoreboard players reset .Spacer2 elmulti_global
execute if data storage elmulti:temp ggoal{val:""} run return 0

execute if data storage elmulti:temp ggoal{val:" "} run scoreboard players reset .Goal elmulti_global
execute if data storage elmulti:temp ggoal{val:" "} run scoreboard players reset .Spacer2 elmulti_global
execute if data storage elmulti:temp ggoal{val:" "} run return 0

# Otherwise restore .Spacer2 and write .Goal
scoreboard players set .Spacer2 elmulti_global 20
scoreboard players display numberformat .Spacer2 elmulti_global blank
scoreboard players display name .Spacer2 elmulti_global {"text":"-----------------------","color":"gray"}

scoreboard players set .Goal elmulti_global 10
function elmulti:admin/write_group_goal with storage elmulti:temp ggoal
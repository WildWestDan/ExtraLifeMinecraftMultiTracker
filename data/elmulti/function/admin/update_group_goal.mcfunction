# Solo Mode (0 or 1 fundraisers): match personal goal labels
execute if score #is_group_mode elmulti_const matches 0 if data storage elmulti:global data{goal_mode:"campaign"} run data modify storage elmulti:temp ggoal.label set value "Campaign Goal: "
execute if score #is_group_mode elmulti_const matches 0 if data storage elmulti:global data{goal_mode:"stretch"} run data modify storage elmulti:temp ggoal.label set value "Stretch Goal: "

# Group Mode (2+ fundraisers): use group goal labels
execute if score #is_group_mode elmulti_const matches 1 if data storage elmulti:global data{goal_mode:"campaign"} run data modify storage elmulti:temp ggoal.label set value "Group Goal: "
execute if score #is_group_mode elmulti_const matches 1 if data storage elmulti:global data{goal_mode:"stretch"} run data modify storage elmulti:temp ggoal.label set value "Group Stretch: "

# Copy the goal value
execute if data storage elmulti:global data{goal_mode:"campaign"} run data modify storage elmulti:temp ggoal.val set from storage elmulti:global data.campaign_goal
execute if data storage elmulti:global data{goal_mode:"stretch"} run data modify storage elmulti:temp ggoal.val set from storage elmulti:global data.stretch_goal

function elmulti:admin/write_group_goal with storage elmulti:temp ggoal
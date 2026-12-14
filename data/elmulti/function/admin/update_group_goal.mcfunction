execute if data storage elmulti:global data{goal_mode:"campaign"} run data modify storage elmulti:temp ggoal.label set value "Group Goal: "
execute if data storage elmulti:global data{goal_mode:"campaign"} run data modify storage elmulti:temp ggoal.val set from storage elmulti:global data.campaign_goal

execute if data storage elmulti:global data{goal_mode:"stretch"} run data modify storage elmulti:temp ggoal.label set value "Group Stretch: "
execute if data storage elmulti:global data{goal_mode:"stretch"} run data modify storage elmulti:temp ggoal.val set from storage elmulti:global data.stretch_goal

function elmulti:admin/write_group_goal with storage elmulti:temp ggoal
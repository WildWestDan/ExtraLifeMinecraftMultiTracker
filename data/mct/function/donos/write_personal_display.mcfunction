$execute if score #is_group_mode mct_const matches 0 run scoreboard players display name .PersonalTotal mct_p$(id) [{"text":"$$(dol).$(pad)$(cnt)","color":"green","bold":true},{"text":" - Current Total","color":"aqua"}]
$execute if score #is_group_mode mct_const matches 1 run scoreboard players display name .PersonalTotal mct_p$(id) [{"text":"$$(dol).$(pad)$(cnt)","color":"green","bold":true},{"text":" - Personal Total","color":"aqua"}]

$execute if score #pd_split mct_const matches 1 run scoreboard players set .ServerTotal mct_p$(id) 93
$execute if score #pd_split mct_const matches 1 run scoreboard players display numberformat .ServerTotal mct_p$(id) blank
$execute if score #pd_split mct_const matches 1 run scoreboard players display name .ServerTotal mct_p$(id) [{"text":"$$(sdol).$(spad)$(scnt)","color":"gold","bold":true},{"text":" - On Server","color":"aqua"}]
$execute unless score #pd_split mct_const matches 1 run scoreboard players reset .ServerTotal mct_p$(id)
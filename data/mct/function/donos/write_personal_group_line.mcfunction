$execute if score #is_group_mode mct_const matches 0 run scoreboard players reset .GroupTotal $(obj)
$execute if score #is_group_mode mct_const matches 1 run scoreboard players set .GroupTotal $(obj) 100
$execute if score #is_group_mode mct_const matches 1 run scoreboard players display numberformat .GroupTotal $(obj) blank
$execute if score #is_group_mode mct_const matches 1 run scoreboard players display name .GroupTotal $(obj) [{"text":"$$(dol).$(pad)$(cnt)","color":"dark_green","bold":true},{"text":" - Group Total","color":"aqua"}]
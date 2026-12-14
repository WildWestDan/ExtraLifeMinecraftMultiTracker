$execute if score #is_group_mode elmulti_const matches 0 run scoreboard players reset .GroupTotal $(obj)
$execute if score #is_group_mode elmulti_const matches 1 run scoreboard players set .GroupTotal $(obj) 100
$execute if score #is_group_mode elmulti_const matches 1 run scoreboard players display numberformat .GroupTotal $(obj) blank
$execute if score #is_group_mode elmulti_const matches 1 run scoreboard players display name .GroupTotal $(obj) [{"text":"Group: ","color":"aqua"},{"text":"$$(dol).$(pad)$(cnt)","color":"dark_green"}]
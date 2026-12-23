$scoreboard players set #slot_$(id) mct_slots 0
$data remove storage mct:players p$(id)
$scoreboard players reset .Line1 mct_p$(id)
$scoreboard players reset .Line2 mct_p$(id)
$scoreboard players reset .Line3 mct_p$(id)
$scoreboard players display name .PersonalTotal mct_p$(id) [{"text":"Personal:       ","color":"aqua"},{"text":"$0.00","color":"green","bold":true}]
$scoreboard players reset .Header mct_p$(id)
$scoreboard players reset .Spacer1 mct_p$(id)
$scoreboard players reset .Spacer2 mct_p$(id)
$scoreboard players reset .Goal mct_p$(id)
$scoreboard players reset .ServerTotal mct_p$(id)
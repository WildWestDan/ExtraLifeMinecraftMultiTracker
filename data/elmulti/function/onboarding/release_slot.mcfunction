$scoreboard players set #slot_$(id) elmulti_slots 0
$data remove storage elmulti:players p$(id)
$scoreboard players reset .Line1 elmulti_p$(id)
$scoreboard players reset .Line2 elmulti_p$(id)
$scoreboard players reset .Line3 elmulti_p$(id)
$scoreboard players display name .PersonalTotal elmulti_p$(id) [{"text":"Personal: ","color":"aqua"},{"text":"$0.00","color":"green"}]
$scoreboard players display name .Goal elmulti_p$(id) [{"text":"Campaign Goal: ","color":"aqua"},{"text":"Not Set","color":"gray"}]
$scoreboard players display numberformat .GroupTotal $(obj) blank
$scoreboard players display numberformat .PersonalTotal $(obj) blank
$scoreboard players display numberformat .Spacer1 $(obj) blank
$scoreboard players display numberformat .Header $(obj) blank
$scoreboard players display numberformat .Line1 $(obj) blank
$scoreboard players display numberformat .Line2 $(obj) blank
$scoreboard players display numberformat .Line3 $(obj) blank
$scoreboard players display numberformat .Spacer2 $(obj) blank
$scoreboard players display numberformat .Goal $(obj) blank

$scoreboard players set .GroupTotal $(obj) 100
$scoreboard players set .PersonalTotal $(obj) 95
$scoreboard players set .Spacer1 $(obj) 90
$scoreboard players set .Header $(obj) 80
$scoreboard players set .Spacer2 $(obj) 20
$scoreboard players set .Goal $(obj) 10

$scoreboard players display name .PersonalTotal $(obj) [{"text":"Personal: ","color":"aqua"},{"text":"$0.00","color":"dark_green"}]
$scoreboard players display name .Spacer1 $(obj) {"text":"-----------------------","color":"gray"}
$scoreboard players display name .Header $(obj) {"text":"MY MILESTONES","color":"gold"}
$scoreboard players display name .Spacer2 $(obj) {"text":"-----------------------","color":"gray"}
$scoreboard players display name .Goal $(obj) [{"text":"Campaign Goal: ","color":"aqua"},{"text":"Not Set","color":"gray"}]
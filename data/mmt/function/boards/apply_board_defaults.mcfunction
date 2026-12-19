$scoreboard players reset .Line1 $(obj)
$scoreboard players reset .Line2 $(obj)
$scoreboard players reset .Line3 $(obj)

$scoreboard players display numberformat .GroupTotal $(obj) blank
$scoreboard players display numberformat .PersonalTotal $(obj) blank
$scoreboard players display numberformat .Spacer1 $(obj) blank
$scoreboard players display numberformat .Header $(obj) blank

$scoreboard players set .GroupTotal $(obj) 100
$scoreboard players set .PersonalTotal $(obj) 95
$scoreboard players set .Spacer1 $(obj) 90
$scoreboard players set .Header $(obj) 80

$scoreboard players display name .PersonalTotal $(obj) [{"text":"$0.00","color":"green",'bold':true},{"text":" - Current Total","color":"aqua"}]

$scoreboard players reset .Spacer1 $(obj)
$scoreboard players reset .Header $(obj)
$scoreboard players reset .Line1 $(obj)
$scoreboard players reset .Line2 $(obj)
$scoreboard players reset .Line3 $(obj)
$scoreboard players reset .Spacer2 $(obj)
$scoreboard players reset .Goal $(obj)
$scoreboard players reset .ElhcTotal $(obj)
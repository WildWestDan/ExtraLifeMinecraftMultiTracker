$scoreboard players set $(slot) elmulti_global $(score)
$scoreboard players display numberformat $(slot) elmulti_global blank
$scoreboard players display name $(slot) elmulti_global [{"text":"$(amt)","color":"yellow"},{"text":" - $(desc)","color":"aqua"}]
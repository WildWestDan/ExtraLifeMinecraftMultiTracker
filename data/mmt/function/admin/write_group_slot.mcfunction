$scoreboard players set $(slot) mmt_global $(score)
$scoreboard players display numberformat $(slot) mmt_global blank
$scoreboard players display name $(slot) mmt_global [{"text":"$(amt)","color":"yellow"},{"text":" - $(desc)","color":"aqua"}]
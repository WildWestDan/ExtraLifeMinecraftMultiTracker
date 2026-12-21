$scoreboard players set $(slot) mct_global $(score)
$scoreboard players display numberformat $(slot) mct_global blank
$scoreboard players display name $(slot) mct_global [{"text":"$(amt)","color":"yellow"},{"text":" - $(desc)","color":"aqua"}]
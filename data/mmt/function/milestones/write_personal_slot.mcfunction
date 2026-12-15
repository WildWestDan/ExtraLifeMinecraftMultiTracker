$scoreboard players set $(slot) mmt_p$(id) $(score)
$scoreboard players display numberformat $(slot) mmt_p$(id) blank
$scoreboard players display name $(slot) mmt_p$(id) [{"text":"$(amt)","color":"yellow"},{"text":" - $(desc)","color":"aqua"}]
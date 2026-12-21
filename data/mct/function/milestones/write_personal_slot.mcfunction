$scoreboard players set $(slot) mct_p$(id) $(score)
$scoreboard players display numberformat $(slot) mct_p$(id) blank
$scoreboard players display name $(slot) mct_p$(id) [{"text":"$(amt)","color":"yellow"},{"text":" - $(desc)","color":"aqua"}]
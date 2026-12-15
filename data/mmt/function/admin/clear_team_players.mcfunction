$team empty mmt_p$(id)
$execute as @a[scores={mmt_player=$(id)}] run tag @s remove mmt_active
$execute as @a[scores={mmt_player=$(id)}] run tag @s remove mmt_global_view
$execute as @a[scores={mmt_player=$(id)}] run scoreboard players reset @s mmt_player
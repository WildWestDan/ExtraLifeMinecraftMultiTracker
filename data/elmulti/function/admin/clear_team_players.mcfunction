$team empty elmulti_p$(id)
$execute as @a[scores={elmulti_player=$(id)}] run tag @s remove elmulti_active
$execute as @a[scores={elmulti_player=$(id)}] run tag @s remove elmulti_global_view
$execute as @a[scores={elmulti_player=$(id)}] run scoreboard players reset @s elmulti_player
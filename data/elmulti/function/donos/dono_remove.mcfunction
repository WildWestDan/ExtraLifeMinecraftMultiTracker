execute unless entity @s[tag=elmulti_active] run scoreboard players reset @s dono_remove
execute unless entity @s[tag=elmulti_active] run return 0

# Subtract from Group Total (clamped at 0)
scoreboard players operation #group_cents elmulti_const -= @s dono_remove
execute if score #group_cents elmulti_const matches ..-1 run scoreboard players set #group_cents elmulti_const 0

# Subtract from Personal Total
execute store result storage elmulti:temp dono.id int 1 run scoreboard players get @s elmulti_player
execute store result storage elmulti:temp dono.amt int 1 run scoreboard players get @s dono_remove
function elmulti:donos/sub_personal_cents with storage elmulti:temp dono

function elmulti:donos/update_personal_display
function elmulti:donos/update_group_display

scoreboard players reset @s dono_remove
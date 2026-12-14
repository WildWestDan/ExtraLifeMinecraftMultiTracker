scoreboard players add #clr_i elmulti_const 1
execute store result storage elmulti:temp free.id int 1 run scoreboard players get #clr_i elmulti_const
function elmulti:onboarding/release_slot with storage elmulti:temp free
function elmulti:admin/clear_team_players with storage elmulti:temp free

execute if score #clr_i elmulti_const matches ..15 run function elmulti:admin/clear_all_loop
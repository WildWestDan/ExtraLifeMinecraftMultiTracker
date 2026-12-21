scoreboard players add #clr_i mct_const 1
execute store result storage mct:temp free.id int 1 run scoreboard players get #clr_i mct_const
function mct:onboarding/release_slot with storage mct:temp free
function mct:admin/clear_team_players with storage mct:temp free

execute if score #clr_i mct_const matches ..15 run function mct:admin/clear_all_loop
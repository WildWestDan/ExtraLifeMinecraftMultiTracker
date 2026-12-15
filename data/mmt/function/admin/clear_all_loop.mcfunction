scoreboard players add #clr_i mmt_const 1
execute store result storage mmt:temp free.id int 1 run scoreboard players get #clr_i mmt_const
function mmt:onboarding/release_slot with storage mmt:temp free
function mmt:admin/clear_team_players with storage mmt:temp free

execute if score #clr_i mmt_const matches ..15 run function mmt:admin/clear_all_loop
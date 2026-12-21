scoreboard players operation #free_id mct_const = @s mct_admin
scoreboard players remove #free_id mct_const 100

execute store result storage mct:temp free.id int 1 run scoreboard players get #free_id mct_const
function mct:onboarding/release_slot with storage mct:temp free

# Empty the team and clear tags for any player currently on that slot
function mct:admin/clear_team_players with storage mct:temp free

# Check for Solo Player before display update
function mct:boards/sync_solo_mode

tellraw @s [{"text":"<MCT> ","color":"aqua"},{"text":"Color slot freed and reset.","color":"white"}]
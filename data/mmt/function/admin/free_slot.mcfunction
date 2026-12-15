scoreboard players operation #free_id mmt_const = @s mmt_admin
scoreboard players remove #free_id mmt_const 100

execute store result storage mmt:temp free.id int 1 run scoreboard players get #free_id mmt_const
function mmt:onboarding/release_slot with storage mmt:temp free

# Empty the team and clear tags for any player currently on that slot
function mmt:admin/clear_team_players with storage mmt:temp free

# Check for Solo Player before display update
function mmt:boards/sync_solo_mode

tellraw @s [{"text":"<Extra Life MMT> ","color":"aqua"},{"text":"Color slot freed and reset.","color":"white"}]
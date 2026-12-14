scoreboard players operation #free_id elmulti_const = @s elmulti_admin
scoreboard players remove #free_id elmulti_const 100

execute store result storage elmulti:temp free.id int 1 run scoreboard players get #free_id elmulti_const
function elmulti:onboarding/release_slot with storage elmulti:temp free

# Empty the team and clear tags for any player currently on that slot
function elmulti:admin/clear_team_players with storage elmulti:temp free

# Check for Solo Player before display update
function elmulti:boards/sync_solo_mode

tellraw @s [{"text":"<Extra Life Tracker> ","color":"red"},{"text":"Color slot freed and reset.","color":"white"}]
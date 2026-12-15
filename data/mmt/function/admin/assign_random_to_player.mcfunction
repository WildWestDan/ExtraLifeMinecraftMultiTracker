# Count how many open slots remain so we don't loop infinitely if all 16 are full
scoreboard players set #active_count mmt_const 0
scoreboard players set #chk_i mmt_const 0
function mmt:boards/count_slots_loop

execute if score #active_count mmt_const matches 16.. run tellraw @s [{"text":"<Extra Life MMT> ","color":"red"},{"text":"All 16 colors are full! Could not assign a color.","color":"white"}]
execute if score #active_count mmt_const matches 16.. run return 0

# Roll a random slot 1..16 until an open one is found
scoreboard players set #found_open mmt_const 0
function mmt:admin/roll_open_slot

# Assign the found slot via existing claim_slot logic
scoreboard players operation @s mmt_claim = #rand_slot mmt_const
function mmt:onboarding/claim_slot
scoreboard players reset @s mmt_claim
# Count how many open slots remain so we don't loop infinitely if all 16 are full
scoreboard players set #active_count mct_const 0
scoreboard players set #chk_i mct_const 0
function mct:boards/count_slots_loop

execute if score #active_count mct_const matches 16.. run tellraw @s [{"text":"<MCT> ","color":"red"},{"text":"All 16 colors are full! Could not assign a color.","color":"white"}]
execute if score #active_count mct_const matches 16.. run return 0

# Roll a random slot 1..16 until an open one is found
scoreboard players set #found_open mct_const 0
function mct:admin/roll_open_slot

# Assign the found slot via existing claim_slot logic
scoreboard players operation @s mct_claim = #rand_slot mct_const
function mct:onboarding/claim_slot
scoreboard players reset @s mct_claim
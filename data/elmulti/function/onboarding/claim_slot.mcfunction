# Double check that player isn't already on a team
execute if entity @s[tag=elmulti_active] run tellraw @s [{"text":"<Extra Life Tracker> ","color":"red"},{"text":"You already have a color! Leave your current color first if you want to switch colors.","color":"white"}]
execute if entity @s[tag=elmulti_active] run return 0

# Copy requested slot (1..16)
scoreboard players operation #req_slot elmulti_const = @s elmulti_claim
scoreboard players operation #slot_idx elmulti_const = #req_slot elmulti_const
scoreboard players remove #slot_idx elmulti_const 1

# Store slot index for macro lookup
execute store result storage elmulti:temp slot.idx int 1 run scoreboard players get #slot_idx elmulti_const
execute store result storage elmulti:temp slot.id int 1 run scoreboard players get #req_slot elmulti_const

# Copy team color & label from registry
function elmulti:onboarding/fetch_slot_meta with storage elmulti:temp slot

# Check if slot is already taken (stored in #slot_<id> elmulti_slots = 1)
function elmulti:onboarding/check_and_assign with storage elmulti:temp slot
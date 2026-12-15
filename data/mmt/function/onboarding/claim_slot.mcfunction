# Double check that player isn't already on a team
execute if entity @s[tag=mmt_active] run tellraw @s [{"text":"<Extra Life MMT> ","color":"red"},{"text":"You already have a color! Leave your current color first if you want to switch colors.","color":"white"}]
execute if entity @s[tag=mmt_active] run tellraw @s [{"text":"<Extra Life MMT> ","color":"red"},{"text":"Note: If you have already set your milestones, ","color":"red"},{"bold":true,"click_event":{"action":"run_command","command":"trigger mmt_book"},"color":"gold","text":"[Click Here]"},{"text":" to get a copy of those so you don't have to type them all out again.","color":"red"}]
execute if entity @s[tag=mmt_active] run return 0


tellraw @p {"bold":true,"click_event":{"action":"run_command","command":"trigger mmt_book"},"color":"gold","text":"[Click Here]"}

# Copy requested slot (1..16)
scoreboard players operation #req_slot mmt_const = @s mmt_claim
scoreboard players operation #slot_idx mmt_const = #req_slot mmt_const
scoreboard players remove #slot_idx mmt_const 1

# Store slot index for macro lookup
execute store result storage mmt:temp slot.idx int 1 run scoreboard players get #slot_idx mmt_const
execute store result storage mmt:temp slot.id int 1 run scoreboard players get #req_slot mmt_const

# Copy team color & label from registry
function mmt:onboarding/fetch_slot_meta with storage mmt:temp slot

# Check if slot is already taken (stored in #slot_<id> mmt_slots = 1)
function mmt:onboarding/check_and_assign with storage mmt:temp slot
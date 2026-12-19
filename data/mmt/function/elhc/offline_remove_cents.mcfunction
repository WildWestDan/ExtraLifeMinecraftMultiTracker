$execute store result score #offline_cents mmt_const run data get storage mmt:players p$(id).offline_cents
$scoreboard players set #offline_remove mmt_const $(amt)
scoreboard players operation #offline_cents mmt_const -= #offline_remove mmt_const
execute if score #offline_cents mmt_const matches ..-1 run scoreboard players set #offline_cents mmt_const 0
$execute store result storage mmt:players p$(id).offline_cents int 1 run scoreboard players get #offline_cents mmt_const

# Remove all 16 teams
team remove elmulti_p1
team remove elmulti_p2
team remove elmulti_p3
team remove elmulti_p4
team remove elmulti_p5
team remove elmulti_p6
team remove elmulti_p7
team remove elmulti_p8
team remove elmulti_p9
team remove elmulti_p10
team remove elmulti_p11
team remove elmulti_p12
team remove elmulti_p13
team remove elmulti_p14
team remove elmulti_p15
team remove elmulti_p16

# Remove all objectives
scoreboard objectives remove elmulti_global
scoreboard objectives remove elmulti_const
scoreboard objectives remove elmulti_slots
scoreboard objectives remove elmulti_player
scoreboard objectives remove elmulti_p1
scoreboard objectives remove elmulti_p2
scoreboard objectives remove elmulti_p3
scoreboard objectives remove elmulti_p4
scoreboard objectives remove elmulti_p5
scoreboard objectives remove elmulti_p6
scoreboard objectives remove elmulti_p7
scoreboard objectives remove elmulti_p8
scoreboard objectives remove elmulti_p9
scoreboard objectives remove elmulti_p10
scoreboard objectives remove elmulti_p11
scoreboard objectives remove elmulti_p12
scoreboard objectives remove elmulti_p13
scoreboard objectives remove elmulti_p14
scoreboard objectives remove elmulti_p15
scoreboard objectives remove elmulti_p16
scoreboard objectives remove elmulti_blank

# Remove all triggers
scoreboard objectives remove ExtraLifeMultiTracker
scoreboard objectives remove elmulti_donation
scoreboard objectives remove elmulti_dono_add
scoreboard objectives remove elmulti_dono_remove
scoreboard objectives remove milestones
scoreboard objectives remove elmulti_admin
scoreboard objectives remove elmulti_claim
scoreboard objectives remove elmulti_book
scoreboard objectives remove elmulti_view
scoreboard objectives remove elmulti_goal_mode
scoreboard objectives remove elmulti_solo

# Remove tags & storage
tag @a remove elmulti_active
tag @a remove elmulti_global_view
tag @a remove elmulti_joined
tag @a remove elmulti_admin
data remove storage elmulti:boards all
data remove storage elmulti:players data
data remove storage elmulti:global data
data remove storage elmulti:temp data

tellraw @a [{"text":"<Extra Life Tracker> ","color":"red"},{"text":"All scoreboards, teams, and data have been wiped. Run /reload to start fresh.","color":"yellow"}]
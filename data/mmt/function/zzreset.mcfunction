# Remove all 16 teams
team remove mmt_p1
team remove mmt_p2
team remove mmt_p3
team remove mmt_p4
team remove mmt_p5
team remove mmt_p6
team remove mmt_p7
team remove mmt_p8
team remove mmt_p9
team remove mmt_p10
team remove mmt_p11
team remove mmt_p12
team remove mmt_p13
team remove mmt_p14
team remove mmt_p15
team remove mmt_p16

# Remove all objectives
scoreboard objectives remove mmt_global
scoreboard objectives remove mmt_const
scoreboard objectives remove mmt_slots
scoreboard objectives remove mmt_player
scoreboard objectives remove mmt_p1
scoreboard objectives remove mmt_p2
scoreboard objectives remove mmt_p3
scoreboard objectives remove mmt_p4
scoreboard objectives remove mmt_p5
scoreboard objectives remove mmt_p6
scoreboard objectives remove mmt_p7
scoreboard objectives remove mmt_p8
scoreboard objectives remove mmt_p9
scoreboard objectives remove mmt_p10
scoreboard objectives remove mmt_p11
scoreboard objectives remove mmt_p12
scoreboard objectives remove mmt_p13
scoreboard objectives remove mmt_p14
scoreboard objectives remove mmt_p15
scoreboard objectives remove mmt_p16
scoreboard objectives remove mmt_blank

# Remove all triggers
scoreboard objectives remove ExtraLifeMMT
scoreboard objectives remove mmt_donation
scoreboard objectives remove mmt_dono_add
scoreboard objectives remove mmt_dono_remove
scoreboard objectives remove milestones
scoreboard objectives remove mmt_admin
scoreboard objectives remove mmt_claim
scoreboard objectives remove mmt_book
scoreboard objectives remove mmt_view
scoreboard objectives remove mmt_goal_mode
scoreboard objectives remove mmt_leave
scoreboard objectives remove mmt_solo
scoreboard objectives remove mmt_elhc
scoreboard objectives remove mmt_elhc_offline_add
scoreboard objectives remove mmt_elhc_offline_remove

# Remove tags & storage
tag @a remove mmt_active
tag @a remove mmt_global_view
tag @a remove mmt_joined
tag @a remove mmt_grant_group_config
tag @a remove mmt_setup_pending
data remove storage mmt:boards all
data remove storage mmt:players p1
data remove storage mmt:players p2
data remove storage mmt:players p3
data remove storage mmt:players p4
data remove storage mmt:players p5
data remove storage mmt:players p6
data remove storage mmt:players p7
data remove storage mmt:players p8
data remove storage mmt:players p9
data remove storage mmt:players p10
data remove storage mmt:players p11
data remove storage mmt:players p12
data remove storage mmt:players p13
data remove storage mmt:players p14
data remove storage mmt:players p15
data remove storage mmt:players p16
data remove storage mmt:global data
data remove storage mmt:temp board
data remove storage mmt:temp book
data remove storage mmt:temp chk
data remove storage mmt:temp cur_board
data remove storage mmt:temp data
data remove storage mmt:temp dono
data remove storage mmt:temp entry
data remove storage mmt:temp export
data remove storage mmt:temp free
data remove storage mmt:temp gd
data remove storage mmt:temp ggoal
data remove storage mmt:temp gm
data remove storage mmt:temp gms
data remove storage mmt:temp goal_fmt
data remove storage mmt:temp gsel
data remove storage mmt:temp gslot
data remove storage mmt:temp leave
data remove storage mmt:temp ms
data remove storage mmt:temp num
data remove storage mmt:temp pd
data remove storage mmt:temp roll
data remove storage mmt:temp sel
data remove storage mmt:temp slot
data remove storage mmt:temp slot_data
data remove storage mmt:temp solo
data remove storage mmt:temp split
data remove storage mmt:temp view

tellraw @a [{"text":"<Extra Life MMT> ","color":"red"},{"text":"All scoreboards, teams, and data have been wiped. Run /reload to start fresh.","color":"yellow"}]
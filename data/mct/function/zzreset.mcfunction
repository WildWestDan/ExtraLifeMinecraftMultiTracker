# Remove all 16 teams
team remove mct_p1
team remove mct_p2
team remove mct_p3
team remove mct_p4
team remove mct_p5
team remove mct_p6
team remove mct_p7
team remove mct_p8
team remove mct_p9
team remove mct_p10
team remove mct_p11
team remove mct_p12
team remove mct_p13
team remove mct_p14
team remove mct_p15
team remove mct_p16

# Remove all objectives
scoreboard objectives remove mct_global
scoreboard objectives remove mct_const
scoreboard objectives remove mct_slots
scoreboard objectives remove mct_player
scoreboard objectives remove mct_last_amt
scoreboard objectives remove mct_last_grp

# Remove all player objectives
scoreboard objectives remove mct_p1
scoreboard objectives remove mct_p2
scoreboard objectives remove mct_p3
scoreboard objectives remove mct_p4
scoreboard objectives remove mct_p5
scoreboard objectives remove mct_p6
scoreboard objectives remove mct_p7
scoreboard objectives remove mct_p8
scoreboard objectives remove mct_p9
scoreboard objectives remove mct_p10
scoreboard objectives remove mct_p11
scoreboard objectives remove mct_p12
scoreboard objectives remove mct_p13
scoreboard objectives remove mct_p14
scoreboard objectives remove mct_p15
scoreboard objectives remove mct_p16
scoreboard objectives remove mct_blank

# Remove all triggers
scoreboard objectives remove MCT
scoreboard objectives remove mct_donation
scoreboard objectives remove mct_dono_add
scoreboard objectives remove mct_dono_remove
scoreboard objectives remove milestones
scoreboard objectives remove mct_admin
scoreboard objectives remove mct_claim
scoreboard objectives remove mct_book
scoreboard objectives remove mct_view
scoreboard objectives remove mct_goal_mode
scoreboard objectives remove mct_leave
scoreboard objectives remove mct_solo
scoreboard objectives remove mct_elhc
scoreboard objectives remove mct_dono_undo
scoreboard objectives remove mct_server_total
scoreboard objectives remove mct_server_optin
scoreboard objectives remove mct_dono_add_server
scoreboard objectives remove mct_dono_add_elsewhere
scoreboard objectives remove mct_dono_remove_server
scoreboard objectives remove mct_dono_remove_elsewhere

# Remove tags & storage
tag @a remove mct_active
tag @a remove mct_global_view
tag @a remove mct_joined
tag @a remove mct_grant_group_config
tag @a remove mct_setup_pending
data remove storage mct:boards all
data remove storage mct:players p1
data remove storage mct:players p2
data remove storage mct:players p3
data remove storage mct:players p4
data remove storage mct:players p5
data remove storage mct:players p6
data remove storage mct:players p7
data remove storage mct:players p8
data remove storage mct:players p9
data remove storage mct:players p10
data remove storage mct:players p11
data remove storage mct:players p12
data remove storage mct:players p13
data remove storage mct:players p14
data remove storage mct:players p15
data remove storage mct:players p16
data remove storage mct:global data
data remove storage mct:temp board
data remove storage mct:temp book
data remove storage mct:temp chk
data remove storage mct:temp cur_board
data remove storage mct:temp data
data remove storage mct:temp dono
data remove storage mct:temp entry
data remove storage mct:temp export
data remove storage mct:temp free
data remove storage mct:temp gd
data remove storage mct:temp ggoal
data remove storage mct:temp gm
data remove storage mct:temp gms
data remove storage mct:temp goal_fmt
data remove storage mct:temp gsel
data remove storage mct:temp gslot
data remove storage mct:temp leave
data remove storage mct:temp ms
data remove storage mct:temp num
data remove storage mct:temp pd
data remove storage mct:temp roll
data remove storage mct:temp sel
data remove storage mct:temp slot
data remove storage mct:temp slot_data
data remove storage mct:temp solo
data remove storage mct:temp split
data remove storage mct:temp view

tellraw @a [{"text":"<MCT> ","color":"red"},{"text":"All scoreboards, teams, and data have been wiped. Run /reload to start fresh.","color":"yellow"}]
# ------------ OBJECTIVES ------------
scoreboard objectives add mct_global dummy {"text":"FUNDRAISING","color":"yellow","bold":true}
scoreboard objectives add mct_const dummy
scoreboard objectives add mct_slots dummy
scoreboard objectives add mct_player dummy
scoreboard objectives add mct_last_amt dummy
scoreboard objectives add mct_last_grp dummy
scoreboard objectives add mct_server_optin dummy
scoreboard objectives add mct_blank dummy " "

# ------------ TRIGGERS ------------
scoreboard objectives add MCT trigger
scoreboard objectives add mct_donation trigger
scoreboard objectives add mct_dono_add trigger
scoreboard objectives add mct_dono_remove trigger
scoreboard objectives add milestones trigger
scoreboard objectives add mct_admin trigger
scoreboard objectives add mct_claim trigger
scoreboard objectives add mct_book trigger
scoreboard objectives add mct_view trigger
scoreboard objectives add mct_goal_mode trigger
scoreboard objectives add mct_leave trigger
scoreboard objectives add mct_solo trigger
scoreboard objectives add mct_elhc trigger
scoreboard objectives add mct_dono_undo trigger
scoreboard objectives add mct_server_total trigger
scoreboard objectives add mct_dono_add_server trigger
scoreboard objectives add mct_dono_add_elsewhere trigger
scoreboard objectives add mct_dono_remove_server trigger
scoreboard objectives add mct_dono_remove_elsewhere trigger

# 16 Personal Team Scoreboards
scoreboard objectives add mct_p1 dummy {"text":"FUNDRAISING","color":"yellow","bold":true}
scoreboard objectives add mct_p2 dummy {"text":"FUNDRAISING","color":"yellow","bold":true}
scoreboard objectives add mct_p3 dummy {"text":"FUNDRAISING","color":"yellow","bold":true}
scoreboard objectives add mct_p4 dummy {"text":"FUNDRAISING","color":"yellow","bold":true}
scoreboard objectives add mct_p5 dummy {"text":"FUNDRAISING","color":"yellow","bold":true}
scoreboard objectives add mct_p6 dummy {"text":"FUNDRAISING","color":"yellow","bold":true}
scoreboard objectives add mct_p7 dummy {"text":"FUNDRAISING","color":"yellow","bold":true}
scoreboard objectives add mct_p8 dummy {"text":"FUNDRAISING","color":"yellow","bold":true}
scoreboard objectives add mct_p9 dummy {"text":"FUNDRAISING","color":"yellow","bold":true}
scoreboard objectives add mct_p10 dummy {"text":"FUNDRAISING","color":"yellow","bold":true}
scoreboard objectives add mct_p11 dummy {"text":"FUNDRAISING","color":"yellow","bold":true}
scoreboard objectives add mct_p12 dummy {"text":"FUNDRAISING","color":"yellow","bold":true}
scoreboard objectives add mct_p13 dummy {"text":"FUNDRAISING","color":"yellow","bold":true}
scoreboard objectives add mct_p14 dummy {"text":"FUNDRAISING","color":"yellow","bold":true}
scoreboard objectives add mct_p15 dummy {"text":"FUNDRAISING","color":"yellow","bold":true}
scoreboard objectives add mct_p16 dummy {"text":"FUNDRAISING","color":"yellow","bold":true}

# Constants
scoreboard players set #10 mct_const 10
scoreboard players set #100 mct_const 100

# ------------ 16 COLORED TEAMS ------------
team add mct_p1 "Aqua"
team modify mct_p1 color aqua
team add mct_p2 "Gold"
team modify mct_p2 color gold
team add mct_p3 "Green"
team modify mct_p3 color green
team add mct_p4 "Light Purple"
team modify mct_p4 color light_purple
team add mct_p5 "Red"
team modify mct_p5 color red
team add mct_p6 "Yellow"
team modify mct_p6 color yellow
team add mct_p7 "Blue"
team modify mct_p7 color blue
team add mct_p8 "Dark Aqua"
team modify mct_p8 color dark_aqua
team add mct_p9 "Dark Green"
team modify mct_p9 color dark_green
team add mct_p10 "Dark Purple"
team modify mct_p10 color dark_purple
team add mct_p11 "Dark Red"
team modify mct_p11 color dark_red
team add mct_p12 "Dark Blue"
team modify mct_p12 color dark_blue
team add mct_p13 "White"
team modify mct_p13 color white
team add mct_p14 "Gray"
team modify mct_p14 color gray
team add mct_p15 "Dark Gray"
team modify mct_p15 color dark_gray
team add mct_p16 "Black"
team modify mct_p16 color black

# Bind each team color to its personal scoreboard objective
scoreboard objectives setdisplay sidebar mct_global
scoreboard objectives setdisplay sidebar.team.aqua mct_p1
scoreboard objectives setdisplay sidebar.team.gold mct_p2
scoreboard objectives setdisplay sidebar.team.green mct_p3
scoreboard objectives setdisplay sidebar.team.light_purple mct_p4
scoreboard objectives setdisplay sidebar.team.red mct_p5
scoreboard objectives setdisplay sidebar.team.yellow mct_p6
scoreboard objectives setdisplay sidebar.team.blue mct_p7
scoreboard objectives setdisplay sidebar.team.dark_aqua mct_p8
scoreboard objectives setdisplay sidebar.team.dark_green mct_p9
scoreboard objectives setdisplay sidebar.team.dark_purple mct_p10
scoreboard objectives setdisplay sidebar.team.dark_red mct_p11
scoreboard objectives setdisplay sidebar.team.dark_blue mct_p12
scoreboard objectives setdisplay sidebar.team.white mct_p13
scoreboard objectives setdisplay sidebar.team.gray mct_p14
scoreboard objectives setdisplay sidebar.team.dark_gray mct_p15
scoreboard objectives setdisplay sidebar.team.black mct_p16

# Storage Registry for Looping All 16 Boards
data modify storage mct:boards all set value [ \
  {id: 1, obj: "mct_p1", team: "mct_p1", color: "aqua", label: "Aqua"}, \
  {id: 2, obj: "mct_p2", team: "mct_p2", color: "gold", label: "Gold"}, \
  {id: 3, obj: "mct_p3", team: "mct_p3", color: "green", label: "Green"}, \
  {id: 4, obj: "mct_p4", team: "mct_p4", color: "light_purple", label: "Light Purple"}, \
  {id: 5, obj: "mct_p5", team: "mct_p5", color: "red", label: "Red"}, \
  {id: 6, obj: "mct_p6", team: "mct_p6", color: "yellow", label: "Yellow"}, \
  {id: 7, obj: "mct_p7", team: "mct_p7", color: "blue", label: "Blue"}, \
  {id: 8, obj: "mct_p8", team: "mct_p8", color: "dark_aqua", label: "Dark Aqua"}, \
  {id: 9, obj: "mct_p9", team: "mct_p9", color: "dark_green", label: "Dark Green"}, \
  {id: 10, obj: "mct_p10", team: "mct_p10", color: "dark_purple", label: "Dark Purple"}, \
  {id: 11, obj: "mct_p11", team: "mct_p11", color: "dark_red", label: "Dark Red"}, \
  {id: 12, obj: "mct_p12", team: "mct_p12", color: "dark_blue", label: "Dark Blue"}, \
  {id: 13, obj: "mct_p13", team: "mct_p13", color: "white", label: "White"}, \
  {id: 14, obj: "mct_p14", team: "mct_p14", color: "gray", label: "Gray"}, \
  {id: 15, obj: "mct_p15", team: "mct_p15", color: "dark_gray", label: "Dark Gray"}, \
  {id: 16, obj: "mct_p16", team: "mct_p16", color: "black", label: "Black"} \
]
tellraw @a [{"text":"<MCT> ","color":"aqua"},{"text":"Minecraft Charity Tracker Loaded!","color":"green"}]
tellraw @a {"text":"-----------------------------------","color":"gray"}
execute unless score #initialized mct_const matches 1 run tellraw @a [{"text":"<MCT> ","color":"aqua"},{"text":"Hello, I'm the Minecraft Charity Tracker. Right now I don't do much except put that yellow \"FUNDRAISING\" text on the blank Display on the side of your screen. If you're an admin, please click: ","color":"white"},{"text":"[Initialize]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"/function mct:init"}}]
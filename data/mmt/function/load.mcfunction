# ------------ OBJECTIVES ------------
scoreboard objectives add mmt_global dummy {"text":"EXTRA LIFE","color":"yellow","bold":true}
scoreboard objectives add mmt_const dummy
scoreboard objectives add mmt_slots dummy
scoreboard objectives add mmt_player dummy


# 16 Personal Team Scoreboards
scoreboard objectives add mmt_p1 dummy {"text":"EXTRA LIFE","color":"yellow","bold":true}
scoreboard objectives add mmt_p2 dummy {"text":"EXTRA LIFE","color":"yellow","bold":true}
scoreboard objectives add mmt_p3 dummy {"text":"EXTRA LIFE","color":"yellow","bold":true}
scoreboard objectives add mmt_p4 dummy {"text":"EXTRA LIFE","color":"yellow","bold":true}
scoreboard objectives add mmt_p5 dummy {"text":"EXTRA LIFE","color":"yellow","bold":true}
scoreboard objectives add mmt_p6 dummy {"text":"EXTRA LIFE","color":"yellow","bold":true}
scoreboard objectives add mmt_p7 dummy {"text":"EXTRA LIFE","color":"yellow","bold":true}
scoreboard objectives add mmt_p8 dummy {"text":"EXTRA LIFE","color":"yellow","bold":true}
scoreboard objectives add mmt_p9 dummy {"text":"EXTRA LIFE","color":"yellow","bold":true}
scoreboard objectives add mmt_p10 dummy {"text":"EXTRA LIFE","color":"yellow","bold":true}
scoreboard objectives add mmt_p11 dummy {"text":"EXTRA LIFE","color":"yellow","bold":true}
scoreboard objectives add mmt_p12 dummy {"text":"EXTRA LIFE","color":"yellow","bold":true}
scoreboard objectives add mmt_p13 dummy {"text":"EXTRA LIFE","color":"yellow","bold":true}
scoreboard objectives add mmt_p14 dummy {"text":"EXTRA LIFE","color":"yellow","bold":true}
scoreboard objectives add mmt_p15 dummy {"text":"EXTRA LIFE","color":"yellow","bold":true}
scoreboard objectives add mmt_p16 dummy {"text":"EXTRA LIFE","color":"yellow","bold":true}

# Constants
scoreboard players set #10 mmt_const 10
scoreboard players set #100 mmt_const 100

# ------------ TRIGGERS ------------
scoreboard objectives add ExtraLifeMMT trigger
scoreboard objectives add mmt_donation trigger
scoreboard objectives add mmt_dono_add trigger
scoreboard objectives add mmt_dono_remove trigger
scoreboard objectives add milestones trigger
scoreboard objectives add mmt_admin trigger
scoreboard objectives add mmt_claim trigger
scoreboard objectives add mmt_book trigger
scoreboard objectives add mmt_view trigger
scoreboard objectives add mmt_goal_mode trigger
scoreboard objectives add mmt_leave trigger
scoreboard objectives add mmt_solo trigger
scoreboard objectives add mmt_elhc trigger
scoreboard objectives add mmt_elhc_offline_add trigger
scoreboard objectives add mmt_elhc_offline_remove trigger

# ------------ 16 COLORED TEAMS ------------
team add mmt_p1 "EL Aqua"
team modify mmt_p1 color aqua
team add mmt_p2 "EL Gold"
team modify mmt_p2 color gold
team add mmt_p3 "EL Green"
team modify mmt_p3 color green
team add mmt_p4 "EL Light Purple"
team modify mmt_p4 color light_purple
team add mmt_p5 "EL Red"
team modify mmt_p5 color red
team add mmt_p6 "EL Yellow"
team modify mmt_p6 color yellow
team add mmt_p7 "EL Blue"
team modify mmt_p7 color blue
team add mmt_p8 "EL Dark Aqua"
team modify mmt_p8 color dark_aqua
team add mmt_p9 "EL Dark Green"
team modify mmt_p9 color dark_green
team add mmt_p10 "EL Dark Purple"
team modify mmt_p10 color dark_purple
team add mmt_p11 "EL Dark Red"
team modify mmt_p11 color dark_red
team add mmt_p12 "EL Dark Blue"
team modify mmt_p12 color dark_blue
team add mmt_p13 "EL White"
team modify mmt_p13 color white
team add mmt_p14 "EL Gray"
team modify mmt_p14 color gray
team add mmt_p15 "EL Dark Gray"
team modify mmt_p15 color dark_gray
team add mmt_p16 "EL Black"
team modify mmt_p16 color black

# Bind each team color to its personal scoreboard objective
scoreboard objectives setdisplay sidebar mmt_global
scoreboard objectives setdisplay sidebar.team.aqua mmt_p1
scoreboard objectives setdisplay sidebar.team.gold mmt_p2
scoreboard objectives setdisplay sidebar.team.green mmt_p3
scoreboard objectives setdisplay sidebar.team.light_purple mmt_p4
scoreboard objectives setdisplay sidebar.team.red mmt_p5
scoreboard objectives setdisplay sidebar.team.yellow mmt_p6
scoreboard objectives setdisplay sidebar.team.blue mmt_p7
scoreboard objectives setdisplay sidebar.team.dark_aqua mmt_p8
scoreboard objectives setdisplay sidebar.team.dark_green mmt_p9
scoreboard objectives setdisplay sidebar.team.dark_purple mmt_p10
scoreboard objectives setdisplay sidebar.team.dark_red mmt_p11
scoreboard objectives setdisplay sidebar.team.dark_blue mmt_p12
scoreboard objectives setdisplay sidebar.team.white mmt_p13
scoreboard objectives setdisplay sidebar.team.gray mmt_p14
scoreboard objectives setdisplay sidebar.team.dark_gray mmt_p15
scoreboard objectives setdisplay sidebar.team.black mmt_p16
scoreboard objectives add mmt_blank dummy " "

# Storage Registry for Looping All 16 Boards
data modify storage mmt:boards all set value [ \
  {id: 1, obj: "mmt_p1", team: "mmt_p1", color: "aqua", label: "Aqua"}, \
  {id: 2, obj: "mmt_p2", team: "mmt_p2", color: "gold", label: "Gold"}, \
  {id: 3, obj: "mmt_p3", team: "mmt_p3", color: "green", label: "Green"}, \
  {id: 4, obj: "mmt_p4", team: "mmt_p4", color: "light_purple", label: "Light Purple"}, \
  {id: 5, obj: "mmt_p5", team: "mmt_p5", color: "red", label: "Red"}, \
  {id: 6, obj: "mmt_p6", team: "mmt_p6", color: "yellow", label: "Yellow"}, \
  {id: 7, obj: "mmt_p7", team: "mmt_p7", color: "blue", label: "Blue"}, \
  {id: 8, obj: "mmt_p8", team: "mmt_p8", color: "dark_aqua", label: "Dark Aqua"}, \
  {id: 9, obj: "mmt_p9", team: "mmt_p9", color: "dark_green", label: "Dark Green"}, \
  {id: 10, obj: "mmt_p10", team: "mmt_p10", color: "dark_purple", label: "Dark Purple"}, \
  {id: 11, obj: "mmt_p11", team: "mmt_p11", color: "dark_red", label: "Dark Red"}, \
  {id: 12, obj: "mmt_p12", team: "mmt_p12", color: "dark_blue", label: "Dark Blue"}, \
  {id: 13, obj: "mmt_p13", team: "mmt_p13", color: "white", label: "White"}, \
  {id: 14, obj: "mmt_p14", team: "mmt_p14", color: "gray", label: "Gray"}, \
  {id: 15, obj: "mmt_p15", team: "mmt_p15", color: "dark_gray", label: "Dark Gray"}, \
  {id: 16, obj: "mmt_p16", team: "mmt_p16", color: "black", label: "Black"} \
]
tellraw @a [{"text":"<Extra Life MMT> ","color":"aqua"},{"text":"Extra Life Minecraft Multi Tracker Loaded!","color":"green"}]
tellraw @a {"text":"-----------------------------------","color":"gray"}
execute unless score #initialized mmt_const matches 1 run tellraw @a [{"text":"<Extra Life MMT> ","color":"aqua"},{"text":"Hello, I'm the Extra Life Tracker. Right now I don't do much except put that yellow \"Extra Life\" text on the blank Display on the side of your screen. If you're an admin, please click: ","color":"white"},{"text":"[Initialize]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"/function mmt:init"}}]
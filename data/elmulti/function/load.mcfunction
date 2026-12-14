# ------------ OBJECTIVES ------------
scoreboard objectives add elmulti_global dummy {"text":"EXTRA LIFE","color":"yellow","bold":true}
scoreboard objectives add elmulti_const dummy
scoreboard objectives add elmulti_slots dummy
scoreboard objectives add elmulti_player dummy


# 16 Personal Team Scoreboards
scoreboard objectives add elmulti_p1 dummy {"text":"EXTRA LIFE","color":"yellow","bold":true}
scoreboard objectives add elmulti_p2 dummy {"text":"EXTRA LIFE","color":"yellow","bold":true}
scoreboard objectives add elmulti_p3 dummy {"text":"EXTRA LIFE","color":"yellow","bold":true}
scoreboard objectives add elmulti_p4 dummy {"text":"EXTRA LIFE","color":"yellow","bold":true}
scoreboard objectives add elmulti_p5 dummy {"text":"EXTRA LIFE","color":"yellow","bold":true}
scoreboard objectives add elmulti_p6 dummy {"text":"EXTRA LIFE","color":"yellow","bold":true}
scoreboard objectives add elmulti_p7 dummy {"text":"EXTRA LIFE","color":"yellow","bold":true}
scoreboard objectives add elmulti_p8 dummy {"text":"EXTRA LIFE","color":"yellow","bold":true}
scoreboard objectives add elmulti_p9 dummy {"text":"EXTRA LIFE","color":"yellow","bold":true}
scoreboard objectives add elmulti_p10 dummy {"text":"EXTRA LIFE","color":"yellow","bold":true}
scoreboard objectives add elmulti_p11 dummy {"text":"EXTRA LIFE","color":"yellow","bold":true}
scoreboard objectives add elmulti_p12 dummy {"text":"EXTRA LIFE","color":"yellow","bold":true}
scoreboard objectives add elmulti_p13 dummy {"text":"EXTRA LIFE","color":"yellow","bold":true}
scoreboard objectives add elmulti_p14 dummy {"text":"EXTRA LIFE","color":"yellow","bold":true}
scoreboard objectives add elmulti_p15 dummy {"text":"EXTRA LIFE","color":"yellow","bold":true}
scoreboard objectives add elmulti_p16 dummy {"text":"EXTRA LIFE","color":"yellow","bold":true}

# Constants
scoreboard players set #10 elmulti_const 10
scoreboard players set #100 elmulti_const 100

# ------------ TRIGGERS ------------
scoreboard objectives add ExtraLifeMultiTracker trigger
scoreboard objectives add elmulti_donation trigger
scoreboard objectives add elmulti_dono_add trigger
scoreboard objectives add elmulti_dono_remove trigger
scoreboard objectives add milestones trigger
scoreboard objectives add elmulti_admin trigger
scoreboard objectives add elmulti_claim trigger
scoreboard objectives add elmulti_book trigger
scoreboard objectives add elmulti_view trigger
scoreboard objectives add elmulti_goal_mode trigger
scoreboard objectives add elmulti_leave trigger
scoreboard objectives add elmulti_solo trigger

# ------------ 16 COLORED TEAMS ------------
team add elmulti_p1 "EL Aqua"
team modify elmulti_p1 color aqua
team add elmulti_p2 "EL Gold"
team modify elmulti_p2 color gold
team add elmulti_p3 "EL Green"
team modify elmulti_p3 color green
team add elmulti_p4 "EL Light Purple"
team modify elmulti_p4 color light_purple
team add elmulti_p5 "EL Red"
team modify elmulti_p5 color red
team add elmulti_p6 "EL Yellow"
team modify elmulti_p6 color yellow
team add elmulti_p7 "EL Blue"
team modify elmulti_p7 color blue
team add elmulti_p8 "EL Dark Aqua"
team modify elmulti_p8 color dark_aqua
team add elmulti_p9 "EL Dark Green"
team modify elmulti_p9 color dark_green
team add elmulti_p10 "EL Dark Purple"
team modify elmulti_p10 color dark_purple
team add elmulti_p11 "EL Dark Red"
team modify elmulti_p11 color dark_red
team add elmulti_p12 "EL Dark Blue"
team modify elmulti_p12 color dark_blue
team add elmulti_p13 "EL White"
team modify elmulti_p13 color white
team add elmulti_p14 "EL Gray"
team modify elmulti_p14 color gray
team add elmulti_p15 "EL Dark Gray"
team modify elmulti_p15 color dark_gray
team add elmulti_p16 "EL Black"
team modify elmulti_p16 color black

# Bind each team color to its personal scoreboard objective
scoreboard objectives setdisplay sidebar elmulti_global
scoreboard objectives setdisplay sidebar.team.aqua elmulti_p1
scoreboard objectives setdisplay sidebar.team.gold elmulti_p2
scoreboard objectives setdisplay sidebar.team.green elmulti_p3
scoreboard objectives setdisplay sidebar.team.light_purple elmulti_p4
scoreboard objectives setdisplay sidebar.team.red elmulti_p5
scoreboard objectives setdisplay sidebar.team.yellow elmulti_p6
scoreboard objectives setdisplay sidebar.team.blue elmulti_p7
scoreboard objectives setdisplay sidebar.team.dark_aqua elmulti_p8
scoreboard objectives setdisplay sidebar.team.dark_green elmulti_p9
scoreboard objectives setdisplay sidebar.team.dark_purple elmulti_p10
scoreboard objectives setdisplay sidebar.team.dark_red elmulti_p11
scoreboard objectives setdisplay sidebar.team.dark_blue elmulti_p12
scoreboard objectives setdisplay sidebar.team.white elmulti_p13
scoreboard objectives setdisplay sidebar.team.gray elmulti_p14
scoreboard objectives setdisplay sidebar.team.dark_gray elmulti_p15
scoreboard objectives setdisplay sidebar.team.black elmulti_p16
scoreboard objectives add elmulti_blank dummy

# Storage Registry for Looping All 16 Boards
data modify storage elmulti:boards all set value [ \
  {id: 1, obj: "elmulti_p1", team: "elmulti_p1", color: "aqua", label: "Aqua"}, \
  {id: 2, obj: "elmulti_p2", team: "elmulti_p2", color: "gold", label: "Gold"}, \
  {id: 3, obj: "elmulti_p3", team: "elmulti_p3", color: "green", label: "Green"}, \
  {id: 4, obj: "elmulti_p4", team: "elmulti_p4", color: "light_purple", label: "Light Purple"}, \
  {id: 5, obj: "elmulti_p5", team: "elmulti_p5", color: "red", label: "Red"}, \
  {id: 6, obj: "elmulti_p6", team: "elmulti_p6", color: "yellow", label: "Yellow"}, \
  {id: 7, obj: "elmulti_p7", team: "elmulti_p7", color: "blue", label: "Blue"}, \
  {id: 8, obj: "elmulti_p8", team: "elmulti_p8", color: "dark_aqua", label: "Dark Aqua"}, \
  {id: 9, obj: "elmulti_p9", team: "elmulti_p9", color: "dark_green", label: "Dark Green"}, \
  {id: 10, obj: "elmulti_p10", team: "elmulti_p10", color: "dark_purple", label: "Dark Purple"}, \
  {id: 11, obj: "elmulti_p11", team: "elmulti_p11", color: "dark_red", label: "Dark Red"}, \
  {id: 12, obj: "elmulti_p12", team: "elmulti_p12", color: "dark_blue", label: "Dark Blue"}, \
  {id: 13, obj: "elmulti_p13", team: "elmulti_p13", color: "white", label: "White"}, \
  {id: 14, obj: "elmulti_p14", team: "elmulti_p14", color: "gray", label: "Gray"}, \
  {id: 15, obj: "elmulti_p15", team: "elmulti_p15", color: "dark_gray", label: "Dark Gray"}, \
  {id: 16, obj: "elmulti_p16", team: "elmulti_p16", color: "black", label: "Black"} \
]
tellraw @a [{"text":"<Extra Life Tracker> ","color":"aqua"},{"text":"Extra Life SMP Tracker Loaded!","color":"green"}]
tellraw @a {"text":"-----------------------------------","color":"gray"}
execute unless score #initialized elmulti_const matches 1 run tellraw @a[scores={}] [{"text":"<Extra Life Tracker> ","color":"aqua"},{"text":"Hello, I'm the Extra Life Tracker. Right now I don't do much except put that yellow \"Extra Life\" text on the blank Didsplay on the side of your screen. If you're an admin, please click: ","color":"white"},{"text":"[Initialize]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"/function elmulti:init"}}]
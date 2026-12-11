# --------------------------------------------------------------- #
#                    CITY DISTRICTS DATAPACK                      #
# --------------------------------------------------------------- #
#                                                                 #
#              Author: https://github.com/maxheyn                 #
#                                                                 #
# --------------------------------------------------------------- #


# Limpia restos de una ejecución fallida
tag @e[type=armor_stand,tag=cd_pending_dark_green] remove cd_pending_dark_green

# Marca solo el armor stand nuevo
tag @n[type=armor_stand,tag=!cd_dist_dark_green] add cd_pending_dark_green

data modify entity @n[type=armor_stand,tag=cd_pending_dark_green] CustomName set from entity @s Item.components.minecraft:custom_name
data merge entity @n[type=armor_stand,tag=cd_pending_dark_green] {Invisible:1b,Marker:1b,NoGravity:1b}
tag @n[type=armor_stand,tag=cd_pending_dark_green] add global.ignore
tag @n[type=armor_stand,tag=cd_pending_dark_green] add global.ignore.pos
tag @n[type=armor_stand,tag=cd_pending_dark_green] add global.ignore.kill

execute at @p run function city_districts:cities/dark_green/show_title_dark_green
particle minecraft:cloud ~ ~ ~ .1 1 .1 0.4 250
playsound minecraft:ui.toast.challenge_complete ambient @e[type=player,distance=..10] ~ ~ ~ 50
tellraw @e[type=player,distance=..1000] [{"text":"[CD] ","color":"dark_green"},{"selector":"@n[type=armor_stand,tag=cd_pending_dark_green]","color":"dark_green"},{"text":" has been founded by ","color":"dark_green"},{"selector":"@p","color":"dark_green"},{"text":"!","color":"dark_green"}]

# Consolida la etiqueta definitiva
tag @n[type=armor_stand,tag=cd_pending_dark_green] add cd_dist_dark_green
tag @e[type=armor_stand,tag=cd_pending_dark_green] remove cd_pending_dark_green

kill @s

# --------------------------------------------------------------- #
#                    CITY DISTRICTS DATAPACK                      #
# --------------------------------------------------------------- #
#                                                                 #
#              Author: https://github.com/maxheyn                 #
#                                                                 #
# --------------------------------------------------------------- #


# Limpia restos de una ejecución fallida
tag @e[type=armor_stand,tag=cd_pending_dark_red] remove cd_pending_dark_red

# Marca solo el armor stand nuevo
tag @n[type=armor_stand,tag=!cd_dist_dark_red] add cd_pending_dark_red

data modify entity @n[type=armor_stand,tag=cd_pending_dark_red] CustomName set from entity @s Item.components.minecraft:custom_name
data merge entity @n[type=armor_stand,tag=cd_pending_dark_red] {Invisible:1b,Marker:1b,NoGravity:1b}
tag @n[type=armor_stand,tag=cd_pending_dark_red] add global.ignore
tag @n[type=armor_stand,tag=cd_pending_dark_red] add global.ignore.pos
tag @n[type=armor_stand,tag=cd_pending_dark_red] add global.ignore.kill

execute at @p run function city_districts:cities/dark_red/show_title_dark_red
particle minecraft:cloud ~ ~ ~ .1 1 .1 0.4 250
playsound minecraft:ui.toast.challenge_complete ambient @e[type=player,distance=..10] ~ ~ ~ 50
tellraw @e[type=player,distance=..1000] [{"text":"[CD] ","color":"dark_red"},{"selector":"@n[type=armor_stand,tag=cd_pending_dark_red]","color":"dark_red"},{"text":" has been founded by ","color":"dark_red"},{"selector":"@p","color":"dark_red"},{"text":"!","color":"dark_red"}]

# Consolida la etiqueta definitiva
tag @n[type=armor_stand,tag=cd_pending_dark_red] add cd_dist_dark_red
tag @e[type=armor_stand,tag=cd_pending_dark_red] remove cd_pending_dark_red

kill @s

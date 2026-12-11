# --------------------------------------------------------------- #
#                    CITY DISTRICTS DATAPACK                      #
# --------------------------------------------------------------- #
#                                                                 #
#              Author: https://github.com/maxheyn                 #
#                                                                 #
# --------------------------------------------------------------- #


# Limpia restos de una ejecución fallida
tag @e[type=armor_stand,tag=cd_pending] remove cd_pending

# Marca solo el armor stand nuevo
tag @n[type=armor_stand,tag=!cd_dist_aqua] add cd_pending

data modify entity @n[type=armor_stand,tag=cd_pending] CustomName set from entity @s Item.components.minecraft:custom_name
data merge entity @n[type=armor_stand,tag=cd_pending] {Invisible:1b,Marker:1b,NoGravity:1b}
tag @n[type=armor_stand,tag=cd_pending] add global.ignore
tag @n[type=armor_stand,tag=cd_pending] add global.ignore.pos
tag @n[type=armor_stand,tag=cd_pending] add global.ignore.kill

execute at @p run function city_districts:cities/aqua/show_title_aqua
particle minecraft:cloud ~ ~ ~ .1 1 .1 0.4 250
playsound minecraft:ui.toast.challenge_complete ambient @e[type=player,distance=..10] ~ ~ ~ 50
tellraw @e[type=player,distance=..1000] [{"text":"[CD] ","color":"dark_aqua"},{"selector":"@n[type=armor_stand,tag=cd_pending]","color":"aqua"},{"text":" has been founded by ","color":"dark_aqua"},{"selector":"@p","color":"dark_aqua"},{"text":"!","color":"dark_aqua"}]

# Consolida la etiqueta definitiva
tag @n[type=armor_stand,tag=cd_pending] add cd_dist_aqua
tag @e[type=armor_stand,tag=cd_pending] remove cd_pending

kill @s
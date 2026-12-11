# --------------------------------------------------------------- #
#                    CITY DISTRICTS DATAPACK                      #
# --------------------------------------------------------------- #
#                                                                 #
#              Author: https://github.com/maxheyn                 #
#                                                                 #
# --------------------------------------------------------------- #


# Limpia restos de una ejecución fallida
tag @e[type=armor_stand,tag=cd_pending_gray] remove cd_pending_gray

# Marca solo el armor stand nuevo
tag @n[type=armor_stand,tag=!cd_dist_gray] add cd_pending_gray

data modify entity @n[type=armor_stand,tag=cd_pending_gray] CustomName set from entity @s Item.components.minecraft:custom_name
data merge entity @n[type=armor_stand,tag=cd_pending_gray] {Invisible:1b,Marker:1b,NoGravity:1b}
tag @n[type=armor_stand,tag=cd_pending_gray] add global.ignore
tag @n[type=armor_stand,tag=cd_pending_gray] add global.ignore.pos
tag @n[type=armor_stand,tag=cd_pending_gray] add global.ignore.kill

execute at @p run function city_districts:cities/gray/show_title_gray
particle minecraft:cloud ~ ~ ~ .1 1 .1 0.4 250
playsound minecraft:ui.toast.challenge_complete ambient @e[type=player,distance=..10] ~ ~ ~ 50
tellraw @e[type=player,distance=..1000] [{"text":"[CD] ","color":"gray"},{"selector":"@n[type=armor_stand,tag=cd_pending_gray]","color":"gray"},{"text":" has been founded by ","color":"gray"},{"selector":"@p","color":"gray"},{"text":"!","color":"gray"}]

# Consolida la etiqueta definitiva
tag @n[type=armor_stand,tag=cd_pending_gray] add cd_dist_gray
tag @e[type=armor_stand,tag=cd_pending_gray] remove cd_pending_gray

kill @s

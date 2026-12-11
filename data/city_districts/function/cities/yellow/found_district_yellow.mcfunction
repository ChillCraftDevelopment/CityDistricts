# --------------------------------------------------------------- #
#                    CITY DISTRICTS DATAPACK                      #
# --------------------------------------------------------------- #
#                                                                 #
#              Author: https://github.com/maxheyn                 #
#                                                                 #
# --------------------------------------------------------------- #


# Limpia restos de una ejecución fallida
tag @e[type=armor_stand,tag=cd_pending_yellow] remove cd_pending_yellow

# Marca solo el armor stand nuevo
tag @n[type=armor_stand,tag=!cd_dist_yellow] add cd_pending_yellow

data modify entity @n[type=armor_stand,tag=cd_pending_yellow] CustomName set from entity @s Item.components.minecraft:custom_name
data merge entity @n[type=armor_stand,tag=cd_pending_yellow] {Invisible:1b,Marker:1b,NoGravity:1b}
tag @n[type=armor_stand,tag=cd_pending_yellow] add global.ignore
tag @n[type=armor_stand,tag=cd_pending_yellow] add global.ignore.pos
tag @n[type=armor_stand,tag=cd_pending_yellow] add global.ignore.kill

execute at @p run function city_districts:cities/yellow/show_title_yellow
particle minecraft:cloud ~ ~ ~ .1 1 .1 0.4 250
playsound minecraft:ui.toast.challenge_complete ambient @e[type=player,distance=..10] ~ ~ ~ 50
tellraw @e[type=player,distance=..1000] [{"text":"[CD] ","color":"yellow"},{"selector":"@n[type=armor_stand,tag=cd_pending_yellow]","color":"yellow"},{"text":" has been founded by ","color":"yellow"},{"selector":"@p","color":"yellow"},{"text":"!","color":"yellow"}]

# Consolida la etiqueta definitiva
tag @n[type=armor_stand,tag=cd_pending_yellow] add cd_dist_yellow
tag @e[type=armor_stand,tag=cd_pending_yellow] remove cd_pending_yellow

kill @s

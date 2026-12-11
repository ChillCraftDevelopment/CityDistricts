# --------------------------------------------------------------- #
#                    CITY DISTRICTS DATAPACK                      #
# --------------------------------------------------------------- #
#                                                                 #
#              Author: https://github.com/maxheyn                 #
#                                                                 #
# --------------------------------------------------------------- #


# Limpia restos de una ejecución fallida
tag @e[type=armor_stand,tag=cd_pending_light_purple] remove cd_pending_light_purple

# Marca solo el armor stand nuevo
tag @n[type=armor_stand,tag=!cd_dist_light_purple] add cd_pending_light_purple

data modify entity @n[type=armor_stand,tag=cd_pending_light_purple] CustomName set from entity @s Item.components.minecraft:custom_name
data merge entity @n[type=armor_stand,tag=cd_pending_light_purple] {Invisible:1b,Marker:1b,NoGravity:1b}
tag @n[type=armor_stand,tag=cd_pending_light_purple] add global.ignore
tag @n[type=armor_stand,tag=cd_pending_light_purple] add global.ignore.pos
tag @n[type=armor_stand,tag=cd_pending_light_purple] add global.ignore.kill

execute at @p run function city_districts:cities/light_purple/show_title_light_purple
particle minecraft:cloud ~ ~ ~ .1 1 .1 0.4 250
playsound minecraft:ui.toast.challenge_complete ambient @e[type=player,distance=..10] ~ ~ ~ 50
tellraw @e[type=player,distance=..1000] [{"text":"[CD] ","color":"light_purple"},{"selector":"@n[type=armor_stand,tag=cd_pending_light_purple]","color":"light_purple"},{"text":" has been founded by ","color":"light_purple"},{"selector":"@p","color":"light_purple"},{"text":"!","color":"light_purple"}]

# Consolida la etiqueta definitiva
tag @n[type=armor_stand,tag=cd_pending_light_purple] add cd_dist_light_purple
tag @e[type=armor_stand,tag=cd_pending_light_purple] remove cd_pending_light_purple

kill @s

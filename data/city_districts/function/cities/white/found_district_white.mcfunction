# --------------------------------------------------------------- #
#                    CITY DISTRICTS DATAPACK                      #
# --------------------------------------------------------------- #
#                                                                 #
#              Author: https://github.com/maxheyn                 #
#                                                                 #
# --------------------------------------------------------------- #


# Limpia restos de una ejecución fallida
tag @e[type=armor_stand,tag=cd_pending_white] remove cd_pending_white

# Marca solo el armor stand nuevo
tag @n[type=armor_stand,tag=!cd_dist_white] add cd_pending_white

data modify entity @n[type=armor_stand,tag=cd_pending_white] CustomName set from entity @s Item.components.minecraft:custom_name
data merge entity @n[type=armor_stand,tag=cd_pending_white] {Invisible:1b,Marker:1b,NoGravity:1b}
tag @n[type=armor_stand,tag=cd_pending_white] add global.ignore
tag @n[type=armor_stand,tag=cd_pending_white] add global.ignore.pos
tag @n[type=armor_stand,tag=cd_pending_white] add global.ignore.kill

execute at @p run function city_districts:cities/white/show_title_white
particle minecraft:cloud ~ ~ ~ .1 1 .1 0.4 250
playsound minecraft:ui.toast.challenge_complete ambient @e[type=player,distance=..10] ~ ~ ~ 50
tellraw @e[type=player,distance=..1000] [{"text":"[CD] ","color":"white"},{"selector":"@n[type=armor_stand,tag=cd_pending_white]","color":"white"},{"text":" has been founded by ","color":"white"},{"selector":"@p","color":"white"},{"text":"!","color":"white"}]

# Consolida la etiqueta definitiva
tag @n[type=armor_stand,tag=cd_pending_white] add cd_dist_white
tag @e[type=armor_stand,tag=cd_pending_white] remove cd_pending_white

kill @s

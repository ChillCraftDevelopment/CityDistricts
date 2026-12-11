# --------------------------------------------------------------- #
#                    CITY DISTRICTS DATAPACK                      #
# --------------------------------------------------------------- #
#                                                                 #
#              Author: https://github.com/maxheyn                 #
#                                                                 #
# --------------------------------------------------------------- #


# Limpia restos de una ejecución fallida
tag @e[type=armor_stand,tag=cd_pending_gold] remove cd_pending_gold

# Marca solo el armor stand nuevo
tag @n[type=armor_stand,tag=!cd_dist_gold] add cd_pending_gold

data modify entity @n[type=armor_stand,tag=cd_pending_gold] CustomName set from entity @s Item.components.minecraft:custom_name
data merge entity @n[type=armor_stand,tag=cd_pending_gold] {Invisible:1b,Marker:1b,NoGravity:1b}
tag @n[type=armor_stand,tag=cd_pending_gold] add global.ignore
tag @n[type=armor_stand,tag=cd_pending_gold] add global.ignore.pos
tag @n[type=armor_stand,tag=cd_pending_gold] add global.ignore.kill

execute at @p run function city_districts:cities/gold/show_title_gold
particle minecraft:cloud ~ ~ ~ .1 1 .1 0.4 250
playsound minecraft:ui.toast.challenge_complete ambient @e[type=player,distance=..10] ~ ~ ~ 50
tellraw @e[type=player,distance=..1000] [{"text":"[CD] ","color":"gold"},{"selector":"@n[type=armor_stand,tag=cd_pending_gold]","color":"gold"},{"text":" has been founded by ","color":"gold"},{"selector":"@p","color":"gold"},{"text":"!","color":"gold"}]

# Consolida la etiqueta definitiva
tag @n[type=armor_stand,tag=cd_pending_gold] add cd_dist_gold
tag @e[type=armor_stand,tag=cd_pending_gold] remove cd_pending_gold

kill @s

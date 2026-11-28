# MULTI PARTS + placeholders via replace_list
#
# Single full command:
#   parts = [{value:"say hi"}]
#   OR parts = [{key:"c"}] + replace_list = [{key:"c",value:"say hi"}]
#
# Multi full commands:
#   config.multi_exec = 1b
#   parts = [{value:"say one"},{value:"say two"},{value:"say three"}]

scoreboard objectives add vf_macro dummy
scoreboard players set #vf_macro.returned vf_macro 0
scoreboard players set #vf_macro.skip vf_macro 0
scoreboard players set #vf_macro.multi vf_macro 0
scoreboard players set #vf_macro.key_found vf_macro 0
scoreboard players set #vf_macro.force_ok vf_macro 0

execute unless data storage vf_macro:in parts run tellraw @a [{"text":"[VF Macro] ","color":"red"},{"text":"ERROR: parts not set","color":"white"}]
execute unless data storage vf_macro:in parts run scoreboard players set #vf_macro.skip vf_macro 1

execute if score #vf_macro.skip vf_macro matches 0 run data modify storage vf_macro:internal resolve_list set from storage vf_macro:in parts
execute if score #vf_macro.skip vf_macro matches 0 run data modify storage vf_macro:out resolved set value []
execute if score #vf_macro.skip vf_macro matches 0 run function vf_macro:core/macro/resolve_parts
execute if score #vf_macro.skip vf_macro matches 0 run function vf_macro:core/macro/join

execute if score #vf_macro.skip vf_macro matches 0 if score #vf_macro.multi vf_macro matches 1 run scoreboard players set #vf_macro.skip vf_macro 1

execute if score #vf_macro.skip vf_macro matches 0 unless data storage vf_macro:out Command run tellraw @a [{"text":"[VF Macro] ","color":"red"},{"text":"ERROR: empty Command after resolve","color":"white"}]
execute if score #vf_macro.skip vf_macro matches 0 unless data storage vf_macro:out Command run scoreboard players set #vf_macro.skip vf_macro 1
execute if score #vf_macro.skip vf_macro matches 0 if data storage vf_macro:out {Command:""} run scoreboard players set #vf_macro.skip vf_macro 1

execute if score #vf_macro.skip vf_macro matches 0 run data modify storage vf_macro:in Command set from storage vf_macro:out Command
execute if score #vf_macro.skip vf_macro matches 0 run function vf_macro:api/macro/run

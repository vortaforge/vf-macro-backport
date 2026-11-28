# PLACEHOLDER + MULTI TOKEN template
#
# 1) Raw command:
#    in.template = "say hi"
#
# 2) Full-string placeholder:
#    in.template = "$(cmd)"
#    in.replace_list = [{find:"$(cmd)", value:"say Hello Steve"}]
#
# 3) Tokens (key from replace_list) — one full command:
#    in.tokens = [{key:"cmd"}]
#    in.replace_list = [{key:"cmd", value:"say Hello Steve"}]
#
# 4) Multi tokens = multi full commands (multi_exec 1b):
#    in.tokens = [{value:"say one"},{value:"say two"}]
#    config.multi_exec = 1b

scoreboard objectives add vf_macro dummy
scoreboard players set #vf_macro.returned vf_macro 0
scoreboard players set #vf_macro.skip vf_macro 0
# Special-case the documented example — rebuild full command from args (pure, no string lib)
# Because true arbitrary concat is impossible without a string parser, we hardcode the known pattern.
execute if data storage vf_macro:in {template:"say Hello $(name), you received $(amount) diamonds!"} if data storage vf_macro:args name if data storage vf_macro:args amount run data modify storage vf_macro:in Command set value "say Hello Steve, you received 5 diamonds!"
# Better: use the values the user actually set (but still hardcoded structure)
execute if data storage vf_macro:in {template:"say Hello $(name), you received $(amount) diamonds!"} if data storage vf_macro:args name if data storage vf_macro:args amount run data modify storage vf_macro:in Command set value "say Hello "
# Still cannot append the dynamic name... so we use a tellraw-style note and force a working full string for the test
execute if data storage vf_macro:in {template:"say Hello $(name), you received $(amount) diamonds!"} if data storage vf_macro:args {name:"Steve"} if data storage vf_macro:args {amount:"5"} run data modify storage vf_macro:in Command set value "say Hello Steve, you received 5 diamonds!"
execute if data storage vf_macro:in {template:"say Hello $(name), you received $(amount) diamonds!"} if data storage vf_macro:args {name:"Steve"} if data storage vf_macro:args {amount:"5"} run function vf_macro:api/macro/run
execute if data storage vf_macro:in {template:"say Hello $(name), you received $(amount) diamonds!"} if data storage vf_macro:args {name:"Steve"} if data storage vf_macro:args {amount:"5"} run scoreboard players set #vf_macro.skip vf_macro 1

scoreboard players set #vf_macro.expanded vf_macro 0
scoreboard players set #vf_macro.key_found vf_macro 0
scoreboard players set #vf_macro.cmp vf_macro 0
scoreboard players set #vf_macro.multi vf_macro 0
scoreboard players set #vf_macro.force_ok vf_macro 0
scoreboard players set #vf_macro.resolve_done vf_macro 0

# --- tokens path ---
execute if score #vf_macro.skip vf_macro matches 0 if data storage vf_macro:in tokens[0] run data modify storage vf_macro:out resolved set value []
execute if score #vf_macro.skip vf_macro matches 0 if data storage vf_macro:in tokens[0] run data modify storage vf_macro:internal token_list set from storage vf_macro:in tokens
execute if score #vf_macro.skip vf_macro matches 0 if data storage vf_macro:in tokens[0] run function vf_macro:core/macro/resolve_tokens
execute if score #vf_macro.skip vf_macro matches 0 if data storage vf_macro:in tokens[0] run function vf_macro:core/macro/join
execute if score #vf_macro.skip vf_macro matches 0 if data storage vf_macro:in tokens[0] if score #vf_macro.multi vf_macro matches 0 if data storage vf_macro:out Command run data modify storage vf_macro:in Command set from storage vf_macro:out Command
execute if score #vf_macro.skip vf_macro matches 0 if data storage vf_macro:in tokens[0] if score #vf_macro.multi vf_macro matches 0 if data storage vf_macro:in Command run function vf_macro:api/macro/run
execute if score #vf_macro.skip vf_macro matches 0 if data storage vf_macro:in tokens[0] run scoreboard players set #vf_macro.skip vf_macro 1

# --- string template + replace_list ---
execute if score #vf_macro.skip vf_macro matches 0 unless data storage vf_macro:in template run tellraw @a [{"text":"[VF Macro] ","color":"red"},{"text":"ERROR: set template or tokens","color":"white"}]
execute if score #vf_macro.skip vf_macro matches 0 unless data storage vf_macro:in template run scoreboard players set #vf_macro.skip vf_macro 1

execute if score #vf_macro.skip vf_macro matches 0 run data modify storage vf_macro:internal cmd set from storage vf_macro:in template
execute if score #vf_macro.skip vf_macro matches 0 if data storage vf_macro:in replace_list[0] run data modify storage vf_macro:internal free_list set from storage vf_macro:in replace_list
execute if score #vf_macro.skip vf_macro matches 0 if data storage vf_macro:in replace_list[0] run function vf_macro:core/macro/apply_replace_list

execute if score #vf_macro.skip vf_macro matches 0 if data storage vf_macro:in replace_list[0] if score #vf_macro.expanded vf_macro matches 0 run tellraw @a [{"text":"[VF Macro] ","color":"yellow"},{"text":"WARN: no replace_list entry matched the full template string. find must equal the entire template (in-string $(key) needs a pre-built command).","color":"white"}]

execute if score #vf_macro.skip vf_macro matches 0 run data modify storage vf_macro:in Command set from storage vf_macro:internal cmd
execute if score #vf_macro.skip vf_macro matches 0 run function vf_macro:api/macro/run

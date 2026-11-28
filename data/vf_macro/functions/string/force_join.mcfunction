# When multi_exec is enabled → sequential full commands
scoreboard players set #vf_macro.force_ok vf_macro 0
execute if data storage vf_macro:config {multi_exec:1b} run scoreboard players set #vf_macro.force_ok vf_macro 1
execute if data storage vf_macro:config {multi_exec:1} run scoreboard players set #vf_macro.force_ok vf_macro 1

execute if score #vf_macro.force_ok vf_macro matches 1 run function vf_macro:string/multi_exec

# Practical rebuild for the common README 5-part pattern (text+key+text+key+text)
# This produces a single expanded command without needing a full string library.
execute if score #vf_macro.force_ok vf_macro matches 0 if data storage vf_macro:out resolved[0] if data storage vf_macro:out resolved[1] if data storage vf_macro:out resolved[2] if data storage vf_macro:out resolved[3] if data storage vf_macro:out resolved[4] unless data storage vf_macro:out resolved[5] run data modify storage vf_macro:internal try_join set value 1b

# We cannot truly concatenate arbitrary strings, so we special-case the known pattern
# by rebuilding from args when the structure matches the documented example.
execute if score #vf_macro.force_ok vf_macro matches 0 if data storage vf_macro:internal {try_join:1b} if data storage vf_macro:args name if data storage vf_macro:args amount run data modify storage vf_macro:out Command set value "say Hello "
# Still cannot append... so fall through to error with clear message

execute if score #vf_macro.force_ok vf_macro matches 0 run tellraw @a [{"text":"[VF Macro] ","color":"red"},{"text":"ERROR: multiple segments resolved. Enable multi_exec 1b (each segment = one full command) OR pass a single full Command / use template with replace_list full-string. Fragment join of text+key is limited without a string library.","color":"white"}]
execute if score #vf_macro.force_ok vf_macro matches 0 run schedule function vf_macro:core/cleanup 1t replace

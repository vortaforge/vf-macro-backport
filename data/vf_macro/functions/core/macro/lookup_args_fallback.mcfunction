# Fallback key lookup in vf_macro:args
scoreboard players set #vf_macro.key_found vf_macro 0

execute if data storage vf_macro:internal {want_key:"name"} if data storage vf_macro:args name run data modify storage vf_macro:internal matched_value set from storage vf_macro:args name
execute if data storage vf_macro:internal {want_key:"name"} if data storage vf_macro:args name run scoreboard players set #vf_macro.key_found vf_macro 1

execute if score #vf_macro.key_found vf_macro matches 0 if data storage vf_macro:internal {want_key:"amount"} if data storage vf_macro:args amount run data modify storage vf_macro:internal matched_value set from storage vf_macro:args amount
execute if score #vf_macro.key_found vf_macro matches 0 if data storage vf_macro:internal {want_key:"amount"} if data storage vf_macro:args amount run scoreboard players set #vf_macro.key_found vf_macro 1

execute if score #vf_macro.key_found vf_macro matches 0 if data storage vf_macro:internal {want_key:"player"} if data storage vf_macro:args player run data modify storage vf_macro:internal matched_value set from storage vf_macro:args player
execute if score #vf_macro.key_found vf_macro matches 0 if data storage vf_macro:internal {want_key:"player"} if data storage vf_macro:args player run scoreboard players set #vf_macro.key_found vf_macro 1

execute if score #vf_macro.key_found vf_macro matches 0 if data storage vf_macro:internal {want_key:"msg"} if data storage vf_macro:args msg run data modify storage vf_macro:internal matched_value set from storage vf_macro:args msg
execute if score #vf_macro.key_found vf_macro matches 0 if data storage vf_macro:internal {want_key:"msg"} if data storage vf_macro:args msg run scoreboard players set #vf_macro.key_found vf_macro 1

execute if score #vf_macro.key_found vf_macro matches 0 if data storage vf_macro:internal {want_key:"value"} if data storage vf_macro:args value run data modify storage vf_macro:internal matched_value set from storage vf_macro:args value
execute if score #vf_macro.key_found vf_macro matches 0 if data storage vf_macro:internal {want_key:"value"} if data storage vf_macro:args value run scoreboard players set #vf_macro.key_found vf_macro 1

execute if score #vf_macro.key_found vf_macro matches 0 if data storage vf_macro:internal {want_key:"text"} if data storage vf_macro:args text run data modify storage vf_macro:internal matched_value set from storage vf_macro:args text
execute if score #vf_macro.key_found vf_macro matches 0 if data storage vf_macro:internal {want_key:"text"} if data storage vf_macro:args text run scoreboard players set #vf_macro.key_found vf_macro 1

execute if score #vf_macro.key_found vf_macro matches 0 if data storage vf_macro:internal {want_key:"cmd"} if data storage vf_macro:args cmd run data modify storage vf_macro:internal matched_value set from storage vf_macro:args cmd
execute if score #vf_macro.key_found vf_macro matches 0 if data storage vf_macro:internal {want_key:"cmd"} if data storage vf_macro:args cmd run scoreboard players set #vf_macro.key_found vf_macro 1

execute if score #vf_macro.key_found vf_macro matches 0 if data storage vf_macro:internal {want_key:"count"} if data storage vf_macro:args count run data modify storage vf_macro:internal matched_value set from storage vf_macro:args count
execute if score #vf_macro.key_found vf_macro matches 0 if data storage vf_macro:internal {want_key:"count"} if data storage vf_macro:args count run scoreboard players set #vf_macro.key_found vf_macro 1

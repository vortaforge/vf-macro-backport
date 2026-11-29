# Helper for finish/parts. Expects storage vf_macro:internal page = the page string.
# If that exact string exists as a key under vf_macro:args, append {key:page},
# otherwise append {value:page}.

scoreboard players set #vf_macro.page_is_key vf_macro 0

# Check a whitelist of common keys by comparing the page text to the key name.
# (We cannot dynamically test "does args have a key whose name equals this string"
# without a string library, so we whitelist the same keys the rest of the pack uses.)

execute if data storage vf_macro:internal {page:"name"} if data storage vf_macro:args name run scoreboard players set #vf_macro.page_is_key vf_macro 1
execute if data storage vf_macro:internal {page:"amount"} if data storage vf_macro:args amount run scoreboard players set #vf_macro.page_is_key vf_macro 1
execute if data storage vf_macro:internal {page:"player"} if data storage vf_macro:args player run scoreboard players set #vf_macro.page_is_key vf_macro 1
execute if data storage vf_macro:internal {page:"msg"} if data storage vf_macro:args msg run scoreboard players set #vf_macro.page_is_key vf_macro 1
execute if data storage vf_macro:internal {page:"value"} if data storage vf_macro:args value run scoreboard players set #vf_macro.page_is_key vf_macro 1
execute if data storage vf_macro:internal {page:"text"} if data storage vf_macro:args text run scoreboard players set #vf_macro.page_is_key vf_macro 1
execute if data storage vf_macro:internal {page:"cmd"} if data storage vf_macro:args cmd run scoreboard players set #vf_macro.page_is_key vf_macro 1
execute if data storage vf_macro:internal {page:"count"} if data storage vf_macro:args count run scoreboard players set #vf_macro.page_is_key vf_macro 1
execute if data storage vf_macro:internal {page:"func"} if data storage vf_macro:args func run scoreboard players set #vf_macro.page_is_key vf_macro 1
execute if data storage vf_macro:internal {page:"selector"} if data storage vf_macro:args selector run scoreboard players set #vf_macro.page_is_key vf_macro 1
execute if data storage vf_macro:internal {page:"test"} if data storage vf_macro:args test run scoreboard players set #vf_macro.page_is_key vf_macro 1
execute if data storage vf_macro:internal {page:"cmd1"} if data storage vf_macro:args cmd1 run scoreboard players set #vf_macro.page_is_key vf_macro 1

# Also accept the key if it appears in replace_list (key field)
execute if score #vf_macro.page_is_key vf_macro matches 0 if data storage vf_macro:in replace_list[0] run data modify storage vf_macro:internal want_key set from storage vf_macro:internal page
execute if score #vf_macro.page_is_key vf_macro matches 0 if data storage vf_macro:in replace_list[0] run data modify storage vf_macro:internal scan_list set from storage vf_macro:in replace_list
execute if score #vf_macro.page_is_key vf_macro matches 0 if data storage vf_macro:in replace_list[0] run scoreboard players set #vf_macro.key_found vf_macro 0
execute if score #vf_macro.page_is_key vf_macro matches 0 if data storage vf_macro:in replace_list[0] run function vf_macro:core/macro/match_key_in_list
execute if score #vf_macro.page_is_key vf_macro matches 0 if data storage vf_macro:in replace_list[0] if score #vf_macro.key_found vf_macro matches 1 run scoreboard players set #vf_macro.page_is_key vf_macro 1

# Append
execute if score #vf_macro.page_is_key vf_macro matches 1 run data modify storage vf_macro:in parts append value {key:""}
execute if score #vf_macro.page_is_key vf_macro matches 1 run data modify storage vf_macro:in parts[-1].key set from storage vf_macro:internal page

execute if score #vf_macro.page_is_key vf_macro matches 0 run data modify storage vf_macro:in parts append value {value:""}
execute if score #vf_macro.page_is_key vf_macro matches 0 run data modify storage vf_macro:in parts[-1].value set from storage vf_macro:internal page

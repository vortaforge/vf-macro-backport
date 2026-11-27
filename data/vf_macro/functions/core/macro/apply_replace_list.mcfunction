execute unless data storage vf_macro:internal free_list[0] run scoreboard players set #vf_macro.free_done vf_macro 1

execute if data storage vf_macro:internal free_list[0] run data modify storage vf_macro:internal free_item set from storage vf_macro:internal free_list[0]
execute if data storage vf_macro:internal free_list[0] run data remove storage vf_macro:internal free_list[0]

# If find missing but key present: only match when entire cmd is the literal key (rare)
execute unless data storage vf_macro:internal free_item.find if data storage vf_macro:internal free_item.key run data modify storage vf_macro:internal free_item.find set from storage vf_macro:internal free_item.key

# Full-string equality replace
execute if data storage vf_macro:internal free_item.find run data modify storage vf_macro:string tmp.check set from storage vf_macro:internal cmd
execute if data storage vf_macro:internal free_item.find run execute store success score #vf_macro.cmp vf_macro run data modify storage vf_macro:string tmp.check set from storage vf_macro:internal free_item.find
execute if data storage vf_macro:internal free_item.find if score #vf_macro.cmp vf_macro matches 0 if data storage vf_macro:internal free_item.value run data modify storage vf_macro:internal cmd set from storage vf_macro:internal free_item.value
execute if data storage vf_macro:internal free_item.find if score #vf_macro.cmp vf_macro matches 0 if data storage vf_macro:internal free_item.value run scoreboard players set #vf_macro.expanded vf_macro 1

execute if data storage vf_macro:internal free_list[0] run function vf_macro:core/macro/apply_replace_list

# Finish for [12] macro/parts
# Each book page becomes one part (up to 5).
# Heuristic per page:
#   - If the exact page text exists as a key in vf_macro:args → treat as {key:"..."}
#     (then resolve_list looks up replace_list first, then args)
#   - Otherwise treat as {value:"..."} (full command)
# Existing in.replace_list is left intact.

scoreboard players set #vf_macro.had_book vf_macro 0
execute if data entity @s SelectedItem.tag.pages[0] run scoreboard players set #vf_macro.had_book vf_macro 1

execute if score #vf_macro.had_book vf_macro matches 0 run tellraw @s [{"text":"[VF Macro Trigger] ","color":"red"},{"text":"No written book in your hand. Write one full command or key per page, hold the book, then SUBMIT.","color":"white"}]

execute if score #vf_macro.had_book vf_macro matches 1 run data modify storage vf_macro:in parts set value []

# --- page 0 ---
execute if score #vf_macro.had_book vf_macro matches 1 if data entity @s SelectedItem.tag.pages[0] run data modify storage vf_macro:internal page set from entity @s SelectedItem.tag.pages[0]
execute if score #vf_macro.had_book vf_macro matches 1 if data entity @s SelectedItem.tag.pages[0] run function vf_macro:trigger/finish/parts_add_page

# --- page 1 ---
execute if score #vf_macro.had_book vf_macro matches 1 if data entity @s SelectedItem.tag.pages[1] run data modify storage vf_macro:internal page set from entity @s SelectedItem.tag.pages[1]
execute if score #vf_macro.had_book vf_macro matches 1 if data entity @s SelectedItem.tag.pages[1] run function vf_macro:trigger/finish/parts_add_page

# --- page 2 ---
execute if score #vf_macro.had_book vf_macro matches 1 if data entity @s SelectedItem.tag.pages[2] run data modify storage vf_macro:internal page set from entity @s SelectedItem.tag.pages[2]
execute if score #vf_macro.had_book vf_macro matches 1 if data entity @s SelectedItem.tag.pages[2] run function vf_macro:trigger/finish/parts_add_page

# --- page 3 ---
execute if score #vf_macro.had_book vf_macro matches 1 if data entity @s SelectedItem.tag.pages[3] run data modify storage vf_macro:internal page set from entity @s SelectedItem.tag.pages[3]
execute if score #vf_macro.had_book vf_macro matches 1 if data entity @s SelectedItem.tag.pages[3] run function vf_macro:trigger/finish/parts_add_page

# --- page 4 ---
execute if score #vf_macro.had_book vf_macro matches 1 if data entity @s SelectedItem.tag.pages[4] run data modify storage vf_macro:internal page set from entity @s SelectedItem.tag.pages[4]
execute if score #vf_macro.had_book vf_macro matches 1 if data entity @s SelectedItem.tag.pages[4] run function vf_macro:trigger/finish/parts_add_page

execute if score #vf_macro.had_book vf_macro matches 1 run data modify storage vf_macro:config multi_exec set value 1b
execute if score #vf_macro.had_book vf_macro matches 1 run function vf_macro:api/macro/parts
execute if score #vf_macro.had_book vf_macro matches 1 run data modify storage vf_macro:config multi_exec set value 0b
execute if score #vf_macro.had_book vf_macro matches 1 run clear @s minecraft:writable_book 1
execute if score #vf_macro.had_book vf_macro matches 1 run tellraw @s [{"text":"[VF Macro Trigger] ","color":"aqua"},{"text":"parts sent to engine (key if present in args, else full command). replace_list is respected.","color":"white"}]

scoreboard players set @s vfm_action 0
scoreboard players set @s vfm_step 0

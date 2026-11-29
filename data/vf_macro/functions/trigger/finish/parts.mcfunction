scoreboard players set #vf_macro.had_book vf_macro 0
execute if data entity @s SelectedItem.tag.pages[0] run scoreboard players set #vf_macro.had_book vf_macro 1
execute if score #vf_macro.had_book vf_macro matches 0 run tellraw @s [{"text":"[VF Macro Trigger] ","color":"red"},{"text":"No written book in your hand. Write one full command per page, hold the book, then SUBMIT.","color":"white"}]
execute if score #vf_macro.had_book vf_macro matches 1 run data modify storage vf_macro:in parts set value []
execute if score #vf_macro.had_book vf_macro matches 1 if data entity @s SelectedItem.tag.pages[0] run data modify storage vf_macro:in parts append value {value:""}
execute if score #vf_macro.had_book vf_macro matches 1 if data entity @s SelectedItem.tag.pages[0] run data modify storage vf_macro:in parts[-1].value set from entity @s SelectedItem.tag.pages[0]
execute if score #vf_macro.had_book vf_macro matches 1 if data entity @s SelectedItem.tag.pages[1] run data modify storage vf_macro:in parts append value {value:""}
execute if score #vf_macro.had_book vf_macro matches 1 if data entity @s SelectedItem.tag.pages[1] run data modify storage vf_macro:in parts[-1].value set from entity @s SelectedItem.tag.pages[1]
execute if score #vf_macro.had_book vf_macro matches 1 if data entity @s SelectedItem.tag.pages[2] run data modify storage vf_macro:in parts append value {value:""}
execute if score #vf_macro.had_book vf_macro matches 1 if data entity @s SelectedItem.tag.pages[2] run data modify storage vf_macro:in parts[-1].value set from entity @s SelectedItem.tag.pages[2]
execute if score #vf_macro.had_book vf_macro matches 1 if data entity @s SelectedItem.tag.pages[3] run data modify storage vf_macro:in parts append value {value:""}
execute if score #vf_macro.had_book vf_macro matches 1 if data entity @s SelectedItem.tag.pages[3] run data modify storage vf_macro:in parts[-1].value set from entity @s SelectedItem.tag.pages[3]
execute if score #vf_macro.had_book vf_macro matches 1 if data entity @s SelectedItem.tag.pages[4] run data modify storage vf_macro:in parts append value {value:""}
execute if score #vf_macro.had_book vf_macro matches 1 if data entity @s SelectedItem.tag.pages[4] run data modify storage vf_macro:in parts[-1].value set from entity @s SelectedItem.tag.pages[4]
# Several pages = several full commands run one after another (multi_exec)
execute if score #vf_macro.had_book vf_macro matches 1 run data modify storage vf_macro:config multi_exec set value 1b
execute if score #vf_macro.had_book vf_macro matches 1 run function vf_macro:api/macro/parts
execute if score #vf_macro.had_book vf_macro matches 1 run data modify storage vf_macro:config multi_exec set value 0b
execute if score #vf_macro.had_book vf_macro matches 1 run clear @s minecraft:writable_book 1
execute if score #vf_macro.had_book vf_macro matches 1 run tellraw @s [{"text":"[VF Macro Trigger] ","color":"aqua"},{"text":"parts sent to engine (one command per page).","color":"white"}]
scoreboard players set @s vfm_action 0
scoreboard players set @s vfm_step 0

scoreboard players set #vf_macro.had_book vf_macro 0
execute if data entity @s SelectedItem.tag.pages[0] run scoreboard players set #vf_macro.had_book vf_macro 1
execute if score #vf_macro.had_book vf_macro matches 0 run tellraw @s [{"text":"[VF Macro Trigger] ","color":"red"},{"text":"No written book in your hand. Need up to 3 pages (name/amount/value).","color":"white"}]
execute if score #vf_macro.had_book vf_macro matches 1 run data modify storage vf_macro:in name set value ""
execute if score #vf_macro.had_book vf_macro matches 1 run data modify storage vf_macro:in amount set value ""
execute if score #vf_macro.had_book vf_macro matches 1 run data modify storage vf_macro:in value set value ""
execute if score #vf_macro.had_book vf_macro matches 1 if data entity @s SelectedItem.tag.pages[0] run data modify storage vf_macro:in name set from entity @s SelectedItem.tag.pages[0]
execute if score #vf_macro.had_book vf_macro matches 1 if data entity @s SelectedItem.tag.pages[1] run data modify storage vf_macro:in amount set from entity @s SelectedItem.tag.pages[1]
execute if score #vf_macro.had_book vf_macro matches 1 if data entity @s SelectedItem.tag.pages[2] run data modify storage vf_macro:in value set from entity @s SelectedItem.tag.pages[2]
execute if score #vf_macro.had_book vf_macro matches 1 run function vf_macro:api/data/set
execute if score #vf_macro.had_book vf_macro matches 1 run clear @s minecraft:writable_book 1
execute if score #vf_macro.had_book vf_macro matches 1 run tellraw @s [{"text":"[VF Macro Trigger] ","color":"aqua"},{"text":"args updated (data/set).","color":"white"}]
scoreboard players set @s vfm_action 0
scoreboard players set @s vfm_step 0

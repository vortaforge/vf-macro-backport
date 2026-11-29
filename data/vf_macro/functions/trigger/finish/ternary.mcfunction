scoreboard players set #vf_macro.had_book vf_macro 0
execute if data entity @s SelectedItem.tag.pages[0] run scoreboard players set #vf_macro.had_book vf_macro 1
execute if score #vf_macro.had_book vf_macro matches 0 run tellraw @s [{"text":"[VF Macro Trigger] ","color":"red"},{"text":"No written book in your hand. Page 1=then, page 2=else.","color":"white"}]
execute if score #vf_macro.had_book vf_macro matches 1 run data modify storage vf_macro:in then set from entity @s SelectedItem.tag.pages[0]
execute if score #vf_macro.had_book vf_macro matches 1 if data entity @s SelectedItem.tag.pages[1] run data modify storage vf_macro:in else set from entity @s SelectedItem.tag.pages[1]
execute if score #vf_macro.had_book vf_macro matches 1 run function vf_macro:api/data/ternary
execute if score #vf_macro.had_book vf_macro matches 1 run clear @s minecraft:writable_book 1
execute if score #vf_macro.had_book vf_macro matches 1 if score #vf_macro.ternary_ok vf_macro matches 1 run tellraw @s [{"text":"[VF Macro Trigger] ","color":"aqua"},{"text":"Result: ","color":"white"},{"nbt":"ternary","storage":"vf_macro:out","color":"yellow"}]
execute if score #vf_macro.had_book vf_macro matches 1 if score #vf_macro.ternary_ok vf_macro matches 0 run tellraw @s [{"text":"[VF Macro Trigger] ","color":"red"},{"text":"ternary failed (selected branch empty).","color":"white"}]
scoreboard players set @s vfm_action 0
scoreboard players set @s vfm_step 0

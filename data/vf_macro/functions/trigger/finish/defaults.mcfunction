# Finish for [20] data/defaults
# Book page 1 = default name, page 2 = default amount
# Builds the compound that api/data/defaults expects: in.defaults

scoreboard players set #vf_macro.had_book vf_macro 0
execute if data entity @s SelectedItem.tag.pages[0] run scoreboard players set #vf_macro.had_book vf_macro 1

execute if score #vf_macro.had_book vf_macro matches 0 run tellraw @s [{"text":"[VF Macro Trigger] ","color":"red"},{"text":"No written book in your hand. Page 1=default name, page 2=default amount.","color":"white"}]

execute if score #vf_macro.had_book vf_macro matches 1 run data modify storage vf_macro:in defaults set value {}
execute if score #vf_macro.had_book vf_macro matches 1 if data entity @s SelectedItem.tag.pages[0] run data modify storage vf_macro:in defaults.name set from entity @s SelectedItem.tag.pages[0]
execute if score #vf_macro.had_book vf_macro matches 1 if data entity @s SelectedItem.tag.pages[1] run data modify storage vf_macro:in defaults.amount set from entity @s SelectedItem.tag.pages[1]
execute if score #vf_macro.had_book vf_macro matches 1 run function vf_macro:api/data/defaults
execute if score #vf_macro.had_book vf_macro matches 1 run clear @s minecraft:writable_book 1
execute if score #vf_macro.had_book vf_macro matches 1 run tellraw @s [{"text":"[VF Macro Trigger] ","color":"aqua"},{"text":"defaults applied (data/defaults).","color":"white"}]

scoreboard players set @s vfm_action 0
scoreboard players set @s vfm_step 0

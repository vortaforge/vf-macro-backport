scoreboard players set #vf_macro.had_book vf_macro 0
execute if data entity @s SelectedItem.tag.pages[0] run scoreboard players set #vf_macro.had_book vf_macro 1
execute if score #vf_macro.had_book vf_macro matches 0 run tellraw @s [{"text":"[VF Macro Trigger] ","color":"red"},{"text":"No written book in your hand. Write the key on page 1, hold the book, then SUBMIT.","color":"white"}]
execute if score #vf_macro.had_book vf_macro matches 1 run data modify storage vf_macro:in tokens set value [{key:""}]
execute if score #vf_macro.had_book vf_macro matches 1 run data modify storage vf_macro:in tokens[0].key set from entity @s SelectedItem.tag.pages[0]
execute if score #vf_macro.had_book vf_macro matches 1 run function vf_macro:api/macro/template
execute if score #vf_macro.had_book vf_macro matches 1 run clear @s minecraft:writable_book 1
execute if score #vf_macro.had_book vf_macro matches 1 run tellraw @s [{"text":"[VF Macro Trigger] ","color":"aqua"},{"text":"template (single key) sent to engine.","color":"white"}]
scoreboard players set @s vfm_action 0
scoreboard players set @s vfm_step 0

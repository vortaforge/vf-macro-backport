scoreboard players set #vf_macro.had_book vf_macro 0
execute if data entity @s SelectedItem.tag.pages[0] run scoreboard players set #vf_macro.had_book vf_macro 1
execute if score #vf_macro.had_book vf_macro matches 0 run tellraw @s [{"text":"[VF Macro Trigger] ","color":"red"},{"text":"No written book in your hand. Write the function command on page 1, hold it, then SUBMIT.","color":"white"}]
execute if score #vf_macro.had_book vf_macro matches 1 run data modify storage vf_macro:in Command set from entity @s SelectedItem.tag.pages[0]
execute if score #vf_macro.had_book vf_macro matches 1 run function vf_macro:api/if_function/run
execute if score #vf_macro.had_book vf_macro matches 1 run clear @s minecraft:writable_book 1
execute if score #vf_macro.had_book vf_macro matches 1 run tellraw @s [{"text":"[VF Macro Trigger] ","color":"aqua"},{"text":"if_function submitted (result in ~2-3 ticks).","color":"white"}]
scoreboard players set @s vfm_action 0
scoreboard players set @s vfm_step 0

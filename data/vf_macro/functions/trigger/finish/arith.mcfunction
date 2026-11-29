scoreboard players set #vf_macro.had_book vf_macro 0
execute if data entity @s SelectedItem.tag.pages[0] run scoreboard players set #vf_macro.had_book vf_macro 1
execute if score #vf_macro.had_book vf_macro matches 0 run tellraw @s [{"text":"[VF Macro Trigger] ","color":"red"},{"text":"No written book in your hand. Write op on page 1: add sub mul div mod min max","color":"white"}]
execute if score #vf_macro.had_book vf_macro matches 1 run data modify storage vf_macro:in op set from entity @s SelectedItem.tag.pages[0]
execute if score #vf_macro.had_book vf_macro matches 1 run function vf_macro:api/data/arith
execute if score #vf_macro.had_book vf_macro matches 1 run clear @s minecraft:writable_book 1
execute if score #vf_macro.had_book vf_macro matches 1 if score #vf_macro.arith_ok vf_macro matches 1 run tellraw @s [{"text":"[VF Macro Trigger] ","color":"aqua"},{"text":"Result: ","color":"white"},{"score":{"name":"#vf_macro.arith","objective":"vf_macro"},"color":"yellow"}]
execute if score #vf_macro.had_book vf_macro matches 1 if score #vf_macro.arith_ok vf_macro matches 0 run tellraw @s [{"text":"[VF Macro Trigger] ","color":"red"},{"text":"arith failed (invalid op or division by zero).","color":"white"}]
scoreboard players set @s vfm_action 0
scoreboard players set @s vfm_step 0

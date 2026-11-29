execute unless score @s vfm_perm matches 1.. run function vf_macro:trigger/perm_denied
execute if score @s vfm_perm matches 1.. run scoreboard players set @s vfm_action 22
execute if score @s vfm_perm matches 1.. run scoreboard players set @s vfm_step 1
execute if score @s vfm_perm matches 1.. run clear @s minecraft:writable_book
execute if score @s vfm_perm matches 1.. run give @s minecraft:writable_book 1
execute if score @s vfm_perm matches 1.. run tellraw @s [{"text":"[VF Macro Trigger] ","color":"aqua"},{"text":"Page 1=args.name, page 2=args.amount, page 3=args.value (via data/from_storage).","color":"white"}]
execute if score @s vfm_perm matches 1.. run tellraw @s [{"text":"[ SUBMIT ]","color":"green","bold":true,"clickEvent":{"action":"run_command","value":"/trigger vfm_submit set 1"},"hoverEvent":{"action":"show_text","value":"Submit book (data/from_storage)"}}]

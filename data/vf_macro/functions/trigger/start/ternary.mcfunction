execute unless score @s vfm_perm matches 1.. run function vf_macro:trigger/perm_denied
execute if score @s vfm_perm matches 1.. run scoreboard players set @s vfm_action 19
execute if score @s vfm_perm matches 1.. run scoreboard players set @s vfm_step 1
execute if score @s vfm_perm matches 1.. run tellraw @s [{"text":"[VF Macro Trigger] data/ternary - step 1/2 ","color":"aqua"},{"text":"Enter 'cond' (0=false, 1=true): /trigger vfm_num set <0|1>  then:","color":"white"}]
execute if score @s vfm_perm matches 1.. run tellraw @s [{"text":"[ CONTINUE ]","color":"green","bold":true,"clickEvent":{"action":"run_command","value":"/trigger vfm_submit set 1"},"hoverEvent":{"action":"show_text","value":"Continue (data/ternary)"}}]

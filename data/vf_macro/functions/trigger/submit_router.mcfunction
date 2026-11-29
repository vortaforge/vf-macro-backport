# Private — dispatches vfm_submit by (vfm_action, vfm_step), then resets and
# re-enables triggers (vanilla disables a trigger after each use).
execute if score @s vfm_action matches 10 if score @s vfm_step matches 1 run function vf_macro:trigger/finish/run
execute if score @s vfm_action matches 11 if score @s vfm_step matches 1 run function vf_macro:trigger/finish/template
execute if score @s vfm_action matches 12 if score @s vfm_step matches 1 run function vf_macro:trigger/finish/parts
execute if score @s vfm_action matches 13 if score @s vfm_step matches 1 run function vf_macro:trigger/finish/if_function
execute if score @s vfm_action matches 16 if score @s vfm_step matches 1 run function vf_macro:trigger/finish/return_value
execute if score @s vfm_action matches 17 if score @s vfm_step matches 1 run function vf_macro:trigger/finish/set
execute if score @s vfm_action matches 18 if score @s vfm_step matches 1 run function vf_macro:trigger/finish/arith_step1
execute if score @s vfm_action matches 18 if score @s vfm_step matches 2 run function vf_macro:trigger/finish/arith_step2
execute if score @s vfm_action matches 18 if score @s vfm_step matches 3 run function vf_macro:trigger/finish/arith
execute if score @s vfm_action matches 19 if score @s vfm_step matches 1 run function vf_macro:trigger/finish/ternary_step1
execute if score @s vfm_action matches 19 if score @s vfm_step matches 2 run function vf_macro:trigger/finish/ternary
execute if score @s vfm_action matches 20 if score @s vfm_step matches 1 run function vf_macro:trigger/finish/defaults
execute if score @s vfm_action matches 22 if score @s vfm_step matches 1 run function vf_macro:trigger/finish/from_storage
execute if score @s vfm_action matches 23 if score @s vfm_step matches 1 run function vf_macro:trigger/finish/from_score
scoreboard players set @s vfm_submit 0
scoreboard players enable @s vfm_menu
scoreboard players enable @s vfm_submit
scoreboard players enable @s vfm_num

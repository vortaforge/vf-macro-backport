# Private — dispatches vfm_submit by (vfm_action, vfm_step), then resets and
# re-enables triggers (vanilla disables a trigger after each use).
#
# CRITICAL: Snapshot vfm_step into a temp score FIRST.
# Finish functions (arith_step1/2, ternary_step1) change vfm_step immediately.
# Without the snapshot, one /trigger vfm_submit would cascade through all steps.

scoreboard players operation #vf_macro.submit_step vf_macro = @s vfm_step

execute if score @s vfm_action matches 10 if score #vf_macro.submit_step vf_macro matches 1 run function vf_macro:trigger/finish/run
execute if score @s vfm_action matches 11 if score #vf_macro.submit_step vf_macro matches 1 run function vf_macro:trigger/finish/template
execute if score @s vfm_action matches 12 if score #vf_macro.submit_step vf_macro matches 1 run function vf_macro:trigger/finish/parts
execute if score @s vfm_action matches 13 if score #vf_macro.submit_step vf_macro matches 1 run function vf_macro:trigger/finish/if_function
execute if score @s vfm_action matches 16 if score #vf_macro.submit_step vf_macro matches 1 run function vf_macro:trigger/finish/return_value
execute if score @s vfm_action matches 17 if score #vf_macro.submit_step vf_macro matches 1 run function vf_macro:trigger/finish/set
execute if score @s vfm_action matches 18 if score #vf_macro.submit_step vf_macro matches 1 run function vf_macro:trigger/finish/arith_step1
execute if score @s vfm_action matches 18 if score #vf_macro.submit_step vf_macro matches 2 run function vf_macro:trigger/finish/arith_step2
execute if score @s vfm_action matches 18 if score #vf_macro.submit_step vf_macro matches 3 run function vf_macro:trigger/finish/arith
execute if score @s vfm_action matches 19 if score #vf_macro.submit_step vf_macro matches 1 run function vf_macro:trigger/finish/ternary_step1
execute if score @s vfm_action matches 19 if score #vf_macro.submit_step vf_macro matches 2 run function vf_macro:trigger/finish/ternary
execute if score @s vfm_action matches 20 if score #vf_macro.submit_step vf_macro matches 1 run function vf_macro:trigger/finish/defaults
execute if score @s vfm_action matches 22 if score #vf_macro.submit_step vf_macro matches 1 run function vf_macro:trigger/finish/from_storage
execute if score @s vfm_action matches 23 if score #vf_macro.submit_step vf_macro matches 1 run function vf_macro:trigger/finish/from_score

scoreboard players set @s vfm_submit 0
scoreboard players enable @s vfm_menu
scoreboard players enable @s vfm_submit
scoreboard players enable @s vfm_num

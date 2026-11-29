# Private — dispatches a vfm_menu action code to its handler, then resets it
# and re-enables triggers (vanilla disables a trigger objective after each use).
execute if score @s vfm_menu matches 1 run function vf_macro:trigger/menu
execute if score @s vfm_menu matches 10 run function vf_macro:trigger/start/run
execute if score @s vfm_menu matches 11 run function vf_macro:trigger/start/template
execute if score @s vfm_menu matches 12 run function vf_macro:trigger/start/parts
execute if score @s vfm_menu matches 13 run function vf_macro:trigger/start/if_function
execute if score @s vfm_menu matches 14 run function vf_macro:trigger/finish/return_success
execute if score @s vfm_menu matches 15 run function vf_macro:trigger/finish/return_fail
execute if score @s vfm_menu matches 16 run function vf_macro:trigger/start/return_value
execute if score @s vfm_menu matches 17 run function vf_macro:trigger/start/set
execute if score @s vfm_menu matches 18 run function vf_macro:trigger/start/arith
execute if score @s vfm_menu matches 19 run function vf_macro:trigger/start/ternary
execute if score @s vfm_menu matches 20 run function vf_macro:trigger/start/defaults
execute if score @s vfm_menu matches 21 run function vf_macro:trigger/help
execute if score @s vfm_menu matches 22 run function vf_macro:trigger/start/from_storage
execute if score @s vfm_menu matches 23 run function vf_macro:trigger/start/from_score
scoreboard players set @s vfm_menu 0
scoreboard players enable @s vfm_menu
scoreboard players enable @s vfm_submit
scoreboard players enable @s vfm_num

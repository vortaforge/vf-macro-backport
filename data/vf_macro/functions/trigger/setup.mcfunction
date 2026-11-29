# PUBLIC — vf_macro:trigger/setup
# Creates permission-gated /trigger objectives and re-enables them for online players
# (needed after /reload; on_join only fires for new logins).
scoreboard objectives add vfm_menu trigger
scoreboard objectives add vfm_submit trigger
scoreboard objectives add vfm_num trigger
scoreboard objectives add vfm_perm dummy
scoreboard objectives add vfm_action dummy
scoreboard objectives add vfm_step dummy
scoreboard objectives add vfm_waiting_if dummy

scoreboard players enable @a vfm_menu
scoreboard players enable @a vfm_submit
scoreboard players enable @a vfm_num

tellraw @a [{"text":"[VF Macro Trigger] ","color":"aqua"},{"text":"Trigger menu ready. Open with: ","color":"white"},{"text":"/trigger vfm_menu set 1","color":"yellow"}]

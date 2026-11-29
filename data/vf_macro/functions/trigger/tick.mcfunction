# Private — #minecraft:tick. Poll triggers and join scan.
execute as @a[tag=!vfm_joined] run function vf_macro:trigger/on_join
execute as @a[scores={vfm_menu=1..}] run function vf_macro:trigger/route
execute as @a[scores={vfm_submit=1..}] run function vf_macro:trigger/submit_router
# Re-enable after any /trigger vfm_num use (vanilla disables on use; num may not go through routers)
execute as @a run scoreboard players enable @s vfm_menu
execute as @a run scoreboard players enable @s vfm_submit
execute as @a run scoreboard players enable @s vfm_num

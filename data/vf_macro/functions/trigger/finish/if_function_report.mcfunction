# Private — scheduled by finish/if_function. The command-block engine is a
# single shared resource (same limitation the base pack already has), so this
# reports the global #vf_macro.if_success to whichever player(s) are waiting.
execute as @a[scores={vfm_waiting_if=1}] if score #vf_macro.if_success vf_macro matches 1 run tellraw @s [{"text":"[VF Macro Trigger] ","color":"aqua"},{"text":"if_function/run -> SUCCESS","color":"green"}]
execute as @a[scores={vfm_waiting_if=1}] if score #vf_macro.if_success vf_macro matches 0 run tellraw @s [{"text":"[VF Macro Trigger] ","color":"aqua"},{"text":"if_function/run -> FAILED","color":"red"}]
scoreboard players set @a vfm_waiting_if 0

scoreboard objectives add vf_macro dummy
scoreboard players set #vf_macro.returned vf_macro 0
scoreboard players set #vf_macro.if_success vf_macro 0
scoreboard players set #vf_macro.version vf_macro 160
scoreboard players set #0 vf_macro 0
scoreboard players set #1 vf_macro 1
scoreboard players set #vf_macro.skip vf_macro 0
scoreboard players set #vf_macro.multi vf_macro 0
scoreboard players set #vf_macro.resolve_done vf_macro 0
scoreboard players set #vf_macro.engine_y vf_macro 0
scoreboard players set #vf_macro.expanded vf_macro 0
scoreboard players set #vf_macro.free_done vf_macro 0
scoreboard players set #vf_macro.cmp vf_macro 0
scoreboard players set #vf_macro.key_found vf_macro 0
scoreboard players set #vf_macro.force_ok vf_macro 0
scoreboard players set #vf_macro.had_book vf_macro 0
scoreboard players set #vf_macro.arith vf_macro 0
scoreboard players set #vf_macro.arith_ok vf_macro 0
scoreboard players set #vf_macro.arith_op vf_macro 0
scoreboard players set #vf_macro.arith_a vf_macro 0
scoreboard players set #vf_macro.arith_b vf_macro 0
scoreboard players set #vf_macro.ternary_cond vf_macro 0
scoreboard players set #vf_macro.ternary_ok vf_macro 0

data modify storage vf_macro:internal version set value "1.6.2"

execute unless data storage vf_macro:config track_output run data modify storage vf_macro:config track_output set value 0b
execute unless data storage vf_macro:config engine_y run data modify storage vf_macro:config engine_y set value 0
execute unless data storage vf_macro:config multi_exec run data modify storage vf_macro:config multi_exec set value 0b

forceload add 0 0
setblock 0 0 0 minecraft:command_block{Command:"",auto:0b,TrackOutput:0b} replace

tellraw @a [{"text":"[VF Macro] ","color":"aqua"},{"text":"v1.6.2 loaded (trigger re-enable fix). Multi-parts + placeholder template + permission-gated trigger menu ready.","color":"white"}]

function vf_macro:trigger/setup

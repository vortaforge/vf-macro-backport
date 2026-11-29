# Private - scheduled by test/step_template
execute if score #vf_macro.test_run vf_macro matches 1 run tellraw @a [{"text":"[VF Macro Test] ","color":"aqua"},{"text":"macro/run: PASS","color":"green"}]
execute unless score #vf_macro.test_run vf_macro matches 1 run tellraw @a [{"text":"[VF Macro Test] ","color":"aqua"},{"text":"macro/run: FAIL","color":"red"}]

execute if score #vf_macro.test_parts vf_macro matches 1 run tellraw @a [{"text":"[VF Macro Test] ","color":"aqua"},{"text":"macro/parts: PASS","color":"green"}]
execute unless score #vf_macro.test_parts vf_macro matches 1 run tellraw @a [{"text":"[VF Macro Test] ","color":"aqua"},{"text":"macro/parts: FAIL","color":"red"}]

execute if score #vf_macro.test_template vf_macro matches 1 run tellraw @a [{"text":"[VF Macro Test] ","color":"aqua"},{"text":"macro/template: PASS","color":"green"}]
execute unless score #vf_macro.test_template vf_macro matches 1 run tellraw @a [{"text":"[VF Macro Test] ","color":"aqua"},{"text":"macro/template: FAIL","color":"red"}]

data remove storage vf_macro:args cmd

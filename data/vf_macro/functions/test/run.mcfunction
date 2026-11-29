# Written with AI (Claude, Anthropic)
# PUBLIC - vf_macro:test/run
# Self-test for the three engine entry points. No book, no menu needed.
# Run on a LOCAL test world:  /function vf_macro:test/run
# Takes about 3 seconds, then prints PASS/FAIL per entry point in chat.
# Each test runs a command that sets one scoreboard value to 1.
# Side effect: removes vf_macro:args cmd when done.

scoreboard players set #vf_macro.test_run vf_macro 0
scoreboard players set #vf_macro.test_parts vf_macro 0
scoreboard players set #vf_macro.test_template vf_macro 0

tellraw @a [{"text":"[VF Macro Test] ","color":"aqua"},{"text":"started, results in about 3 seconds...","color":"white"}]

data modify storage vf_macro:in Command set value "scoreboard players set #vf_macro.test_run vf_macro 1"
function vf_macro:api/macro/run

schedule function vf_macro:test/step_parts 20t replace

# Private - scheduled by test/run
data modify storage vf_macro:args cmd set value "scoreboard players set #vf_macro.test_parts vf_macro 1"
data modify storage vf_macro:in parts set value [{key:"cmd"}]
function vf_macro:api/macro/parts

schedule function vf_macro:test/step_template 20t replace

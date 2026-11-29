# Private - scheduled by test/step_parts
data modify storage vf_macro:args cmd set value "scoreboard players set #vf_macro.test_template vf_macro 1"
data modify storage vf_macro:in tokens set value [{key:"cmd"}]
function vf_macro:api/macro/template

schedule function vf_macro:test/report 20t replace

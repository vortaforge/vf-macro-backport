# VF Macro v2.0.0

## Critical fix
Previous builds called cleanup in the same tick as engine schedule, which deleted
vf_macro:engine pending before the delayed pulse. Commands never ran.

Broken tick.json pointed at a missing namespace (vf_eol_...). Removed.

## Test
/reload
/data modify storage vf_macro:in Command set value "say hello"
/function vf_macro:api/macro/run

Expect chat: hello after about 1 tick.

## multi_exec
/data modify storage vf_macro:config multi_exec set value 1b
/data modify storage vf_macro:in tokens set value [{value:"say one"},{value:"say two"}]
/function vf_macro:api/macro/template

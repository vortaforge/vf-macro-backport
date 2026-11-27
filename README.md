# VF Macro Backport v2.0.0

Command execution engine for Minecraft 1.16-1.20.1.

## Quick start
1. Put this folder or zip in world/datapacks/
2. /reload
3. Run:

data modify storage vf_macro:in Command set value "say hello"
function vf_macro:api/macro/run

## API
- vf_macro:api/macro/run — execute vf_macro:in Command
- vf_macro:api/macro/template — tokens / replace_list
- vf_macro:api/macro/parts — single command from parts
- return / if_function helpers

## Config
data modify storage vf_macro:config engine_y set value 0
data modify storage vf_macro:config multi_exec set value 1b

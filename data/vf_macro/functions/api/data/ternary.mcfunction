# Written with AI (Claude, Anthropic)
# PUBLIC API - vf_macro:api/data/ternary
#
# Conditional select: copies in.then if in.cond is non-zero, else in.else.
#
# Input  (storage vf_macro:in):
#   cond : number   non-zero = true (read with `data get`, so 0.5 truncates to 0 = false;
#                   a non-numeric cond counts as false)
#   then : any      value used when true
#   else : any      value used when false (optional)
# Output:
#   storage vf_macro:out ternary : copy of the chosen branch (removed at the start of every call,
#                                  so it stays absent if the chosen branch was not provided)
#   score #vf_macro.ternary_ok vf_macro : 1 = a branch was copied, 0 = nothing copied
# Side effects: removes in.cond, in.then, in.else.
# Permission: function permission level only (no elevated commands).

scoreboard players set #vf_macro.ternary_cond vf_macro 0
scoreboard players set #vf_macro.ternary_ok vf_macro 0
data remove storage vf_macro:out ternary

execute unless data storage vf_macro:in cond run tellraw @a [{"text":"[VF Macro] ","color":"red"},{"text":"ERROR: ternary: in.cond not set","color":"white"}]

execute if data storage vf_macro:in cond store result score #vf_macro.ternary_cond vf_macro run data get storage vf_macro:in cond

execute if data storage vf_macro:in cond unless score #vf_macro.ternary_cond vf_macro matches 0 if data storage vf_macro:in then run data modify storage vf_macro:out ternary set from storage vf_macro:in then
execute if data storage vf_macro:in cond if score #vf_macro.ternary_cond vf_macro matches 0 if data storage vf_macro:in else run data modify storage vf_macro:out ternary set from storage vf_macro:in else

execute if data storage vf_macro:out ternary run scoreboard players set #vf_macro.ternary_ok vf_macro 1

data remove storage vf_macro:in cond
data remove storage vf_macro:in then
data remove storage vf_macro:in else

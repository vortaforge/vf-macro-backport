# Written with AI (Claude, Anthropic)
# PUBLIC API - vf_macro:api/data/defaults
#
# Fills MISSING keys of storage vf_macro:args from a defaults compound.
# Keys already present in args win (deep merge: defaults first, args on top).
#
# Input  (storage vf_macro:in):
#   defaults : compound   e.g. {name:"Player",amount:"1"}
# Output : storage vf_macro:args (merged)
# Side effects: removes in.defaults; scratch internal.defaults_merge is cleared.
# Permission: function permission level only (no elevated commands).
# Limits: in.defaults must be a compound. If it is not, the merge commands fail
#   and args is left untouched (merge never removes or replaces args keys).

data remove storage vf_macro:internal defaults_merge

execute unless data storage vf_macro:in defaults run tellraw @a [{"text":"[VF Macro] ","color":"red"},{"text":"ERROR: defaults: in.defaults not set","color":"white"}]

execute if data storage vf_macro:in defaults run data modify storage vf_macro:internal defaults_merge set from storage vf_macro:in defaults
execute if data storage vf_macro:in defaults run data modify storage vf_macro:internal defaults_merge merge from storage vf_macro:args
execute if data storage vf_macro:in defaults run data modify storage vf_macro:args {} merge from storage vf_macro:internal defaults_merge

data remove storage vf_macro:in defaults
data remove storage vf_macro:internal defaults_merge

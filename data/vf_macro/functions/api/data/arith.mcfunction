# Written with AI (Claude, Anthropic)
# PUBLIC API - vf_macro:api/data/arith
#
# Integer arithmetic on two storage values using vanilla scoreboard operators.
#
# Input  (storage vf_macro:in):
#   a  : int      left operand
#   b  : int      right operand
#   op : string   one of "add" "sub" "mul" "div" "mod" "min" "max"
# Output:
#   storage vf_macro:out arith : int   (set only on success; removed at the start of every call)
#   score #vf_macro.arith vf_macro     (same value)
#   score #vf_macro.arith_ok vf_macro  (1 = success, 0 = error; an error message is printed)
# Side effects: removes in.a, in.b, in.op.
# Permission: function permission level only (no elevated commands).
# Limits: int32 only. a and b are read with `data get` (decimals are truncated).
#   The TYPE of a/b is NOT validated: a non-numeric value reads as 0 (scratch
#   scores are zeroed first). mul overflow wraps (int32). div/mod by 0 is rejected.
#   div/mod/min/max follow vanilla scoreboard operator semantics.

scoreboard players set #vf_macro.arith_ok vf_macro 0
scoreboard players set #vf_macro.arith_op vf_macro 0
scoreboard players set #vf_macro.arith_a vf_macro 0
scoreboard players set #vf_macro.arith_b vf_macro 0
scoreboard players set #vf_macro.arith vf_macro 0
data remove storage vf_macro:out arith

execute unless data storage vf_macro:in a run tellraw @a [{"text":"[VF Macro] ","color":"red"},{"text":"ERROR: arith: in.a not set","color":"white"}]
execute unless data storage vf_macro:in b run tellraw @a [{"text":"[VF Macro] ","color":"red"},{"text":"ERROR: arith: in.b not set","color":"white"}]
execute unless data storage vf_macro:in op run tellraw @a [{"text":"[VF Macro] ","color":"red"},{"text":"ERROR: arith: in.op not set","color":"white"}]
execute if data storage vf_macro:in a if data storage vf_macro:in b if data storage vf_macro:in op run scoreboard players set #vf_macro.arith_ok vf_macro 1

execute if score #vf_macro.arith_ok vf_macro matches 1 store result score #vf_macro.arith_a vf_macro run data get storage vf_macro:in a
execute if score #vf_macro.arith_ok vf_macro matches 1 store result score #vf_macro.arith_b vf_macro run data get storage vf_macro:in b

# op name -> id (0 = unknown)
execute if score #vf_macro.arith_ok vf_macro matches 1 if data storage vf_macro:in {op:"add"} run scoreboard players set #vf_macro.arith_op vf_macro 1
execute if score #vf_macro.arith_ok vf_macro matches 1 if data storage vf_macro:in {op:"sub"} run scoreboard players set #vf_macro.arith_op vf_macro 2
execute if score #vf_macro.arith_ok vf_macro matches 1 if data storage vf_macro:in {op:"mul"} run scoreboard players set #vf_macro.arith_op vf_macro 3
execute if score #vf_macro.arith_ok vf_macro matches 1 if data storage vf_macro:in {op:"div"} run scoreboard players set #vf_macro.arith_op vf_macro 4
execute if score #vf_macro.arith_ok vf_macro matches 1 if data storage vf_macro:in {op:"mod"} run scoreboard players set #vf_macro.arith_op vf_macro 5
execute if score #vf_macro.arith_ok vf_macro matches 1 if data storage vf_macro:in {op:"min"} run scoreboard players set #vf_macro.arith_op vf_macro 6
execute if score #vf_macro.arith_ok vf_macro matches 1 if data storage vf_macro:in {op:"max"} run scoreboard players set #vf_macro.arith_op vf_macro 7

# validation: unknown op, division by zero
execute if score #vf_macro.arith_ok vf_macro matches 1 if score #vf_macro.arith_op vf_macro matches 0 run tellraw @a [{"text":"[VF Macro] ","color":"red"},{"text":"ERROR: arith: unknown op (use add sub mul div mod min max)","color":"white"}]
execute if score #vf_macro.arith_ok vf_macro matches 1 if score #vf_macro.arith_op vf_macro matches 0 run scoreboard players set #vf_macro.arith_ok vf_macro 0
execute if score #vf_macro.arith_ok vf_macro matches 1 if score #vf_macro.arith_op vf_macro matches 4..5 if score #vf_macro.arith_b vf_macro matches 0 run tellraw @a [{"text":"[VF Macro] ","color":"red"},{"text":"ERROR: arith: div/mod by zero","color":"white"}]
execute if score #vf_macro.arith_ok vf_macro matches 1 if score #vf_macro.arith_op vf_macro matches 4..5 if score #vf_macro.arith_b vf_macro matches 0 run scoreboard players set #vf_macro.arith_ok vf_macro 0

# compute
execute if score #vf_macro.arith_ok vf_macro matches 1 run scoreboard players operation #vf_macro.arith vf_macro = #vf_macro.arith_a vf_macro
execute if score #vf_macro.arith_ok vf_macro matches 1 if score #vf_macro.arith_op vf_macro matches 1 run scoreboard players operation #vf_macro.arith vf_macro += #vf_macro.arith_b vf_macro
execute if score #vf_macro.arith_ok vf_macro matches 1 if score #vf_macro.arith_op vf_macro matches 2 run scoreboard players operation #vf_macro.arith vf_macro -= #vf_macro.arith_b vf_macro
execute if score #vf_macro.arith_ok vf_macro matches 1 if score #vf_macro.arith_op vf_macro matches 3 run scoreboard players operation #vf_macro.arith vf_macro *= #vf_macro.arith_b vf_macro
execute if score #vf_macro.arith_ok vf_macro matches 1 if score #vf_macro.arith_op vf_macro matches 4 run scoreboard players operation #vf_macro.arith vf_macro /= #vf_macro.arith_b vf_macro
execute if score #vf_macro.arith_ok vf_macro matches 1 if score #vf_macro.arith_op vf_macro matches 5 run scoreboard players operation #vf_macro.arith vf_macro %= #vf_macro.arith_b vf_macro
execute if score #vf_macro.arith_ok vf_macro matches 1 if score #vf_macro.arith_op vf_macro matches 6 run scoreboard players operation #vf_macro.arith vf_macro < #vf_macro.arith_b vf_macro
execute if score #vf_macro.arith_ok vf_macro matches 1 if score #vf_macro.arith_op vf_macro matches 7 run scoreboard players operation #vf_macro.arith vf_macro > #vf_macro.arith_b vf_macro

execute if score #vf_macro.arith_ok vf_macro matches 1 store result storage vf_macro:out arith int 1 run scoreboard players get #vf_macro.arith vf_macro

data remove storage vf_macro:in a
data remove storage vf_macro:in b
data remove storage vf_macro:in op

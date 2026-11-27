execute unless data storage vf_macro:string exec_list[0] run function vf_macro:core/cleanup
execute unless data storage vf_macro:string exec_list[0] run scoreboard players set #vf_macro.force_ok vf_macro 1

execute if data storage vf_macro:string exec_list[0] run data modify storage vf_macro:engine Command set from storage vf_macro:string exec_list[0]
execute if data storage vf_macro:string exec_list[0] run data modify storage vf_macro:out Command set from storage vf_macro:string exec_list[0]
execute if data storage vf_macro:string exec_list[0] run data remove storage vf_macro:string exec_list[0]

execute if data storage vf_macro:engine Command run scoreboard players set #vf_macro.skip vf_macro 0
execute if data storage vf_macro:engine Command run data modify storage vf_macro:engine pending set from storage vf_macro:engine Command
execute if data storage vf_macro:engine Command run function vf_macro:core/engine/setup
execute if data storage vf_macro:engine Command run schedule function vf_macro:core/engine/exec_delayed 1t replace

execute if data storage vf_macro:string exec_list[0] run schedule function vf_macro:string/multi_exec_step 6t replace
execute unless data storage vf_macro:string exec_list[0] if data storage vf_macro:engine Command run schedule function vf_macro:string/multi_exec_done 6t replace

# VF Macro v2.0.1

## Working patterns

### Full command (always works)
```
data modify storage vf_macro:in Command set value "say hello"
function vf_macro:api/macro/run
```

### Single placeholder as entire template
```
data modify storage vf_macro:in template set value "$(cmd)"
data modify storage vf_macro:in replace_list set value [{find:"$(cmd)",value:"give @p diamond 1"}]
function vf_macro:api/macro/template
```

### Parts / tokens — one full command
```
data modify storage vf_macro:in replace_list set value [{key:"c",value:"say hello Steve"}]
data modify storage vf_macro:in parts set value [{key:"c"}]
function vf_macro:api/macro/parts
```

### Multi full commands
```
data modify storage vf_macro:config multi_exec set value 1b
data modify storage vf_macro:in parts set value [{value:"say one"},{value:"say two"}]
function vf_macro:api/macro/parts
```

## NOT supported
`Hello $(name)!` in-string expansion (needs string library or 1.20.2+ macros).
Pre-build the full command string, or use one replace_list value that is the entire command.

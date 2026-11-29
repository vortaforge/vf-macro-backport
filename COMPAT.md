# Compatibility matrix (v1.5.6)

| Feature                        | 1.16–1.19          | 1.20 / 1.20.1      | Notes |
|--------------------------------|--------------------|--------------------|-------|
| Engine (command-block tunnel)  | Yes                | Yes                | y=0 technical blocks |
| api/macro/run (finished cmd)   | Yes                | Yes                | Always preferred on older versions |
| api/macro/parts (text+key)     | Partial            | Reliable           | Joins resolved fragments when possible |
| api/macro/template ($(key))    | Limited            | Yes                | Uses known-key expand + parts internally |
| return / if_function           | Yes                | Yes                | Async (~2 ticks for if_success) |
| multi_exec sequential          | Yes                | Yes                | Schedule based |
| api/data/defaults              | Expected           | Expected           | Pure storage; UNVERIFIED in game |
| api/data/arith                 | Expected           | Expected           | Pure scoreboard; UNVERIFIED in game |
| api/data/ternary               | Expected           | Expected           | Pure storage; UNVERIFIED in game |

Technical blocks (engine + optional sign) are placed at y=0 for height compatibility across 1.16+.

No external string library (ostr / suso.str) is required. Full arbitrary substring replace still needs a dedicated string parser if you need it beyond the supported keys and parts API.

Original advanced expand / split_patterns / string helpers are retained for maximum compatibility with previous versions of this pack.

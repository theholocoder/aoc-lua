# Advent of Code - Lua Solutions

Solutions for [Advent of Code](https://adventofcode.com/) challenges written in Lua.

## Prerequisites

- Lua 5.1+ (or LuaJIT)
- [just](https://github.com/casey/just) command runner

## Project Structure

- `YEAR/` - Solutions organized by year
  - `dayXX.lua` - Solution for day XX (both parts)
  - `inputs/dayXX.txt` - Input data for day XX
  - `inputs/dayXX_example.txt` - Example input for testing
- `lib/` - Common utility functions
- `templates/` - Templates for generating new solutions
- `scripts/` - Helper scripts

## Usage

### Selecting the year

The year is detected automatically: in December it is the current year, during the rest of the
year it is the previous one (the latest event). Override it with the `AOC_YEAR` environment variable:

```bash
AOC_YEAR=2025 just list
```

### Generate a new day solution

```bash
just gen 1       # Creates YEAR/day01.lua and its input files
just gen-year    # Creates day01.lua through day12.lua
```

### Run a solution

```bash
just run 1       # Run both parts for day 1
just p1 1        # Run only part 1
just p2 1        # Run only part 2
```

### Test with example input

```bash
just test 1      # Run with inputs/day01_example.txt
just test-all    # Test every generated day
just list        # List puzzles with example test status and stars
```

### Manual execution

You can also run solutions directly:

```bash
cd 2026
LUA_PATH="../?.lua;../?/init.lua;;" lua day01.lua inputs/day01.txt     # Both parts
LUA_PATH="../?.lua;../?/init.lua;;" lua day01.lua inputs/day01.txt 1   # Part 1 only
```

## Development Workflow

1. Generate day file: `just gen 1`
2. Paste input data into `YEAR/inputs/day01.txt`
3. Paste example into `YEAR/inputs/day01_example.txt`
4. Implement solution in `YEAR/day01.lua`
5. Test: `just test 1`
6. Run: `just run 1`

## Utilities

The `lib/utils.lua` module provides common functions:
- String operations: `split()`, `trim()`
- Table operations: `map()`, `filter()`, `sum()`
- File operations: `read_file()`, `read_lines()`

Import in your solutions:
```lua
local utils = require("lib.utils")
```

## Template Structure

Each day file (`dayXX.lua`) follows this structure:

```lua
local utils = require("lib.utils")

local Day = {}

-- Parse input file
function Day.parse_input(filename)
    -- Parse your input here
end

-- Part 1 solution
function Day.part1(data)
    -- Implement part 1 here
    return 0
end

-- Part 2 solution
function Day.part2(data)
    -- Implement part 2 here
    return 0
end

-- Main execution
function Day.run(input_file, part)
    -- Runs part 1, part 2, or both
end

return Day
```

## Tips

- Update `templates/day.lua` to change the template for new days
- Use `just test` with example input to verify your solution
- The `lib/utils.lua` file can be extended with more helper functions
- Each year is self-contained with its own input files

## Quick Start

```bash
just gen 1                 # Generate day 1 of the current event
vim 2026/day01.lua         # Write your solution
vim 2026/inputs/day01.txt  # Add your puzzle input
just run 1                 # Run it
```

local utils = require("lib.utils")
local inspect = require("lib.inspect")

local Day = {}

---@type DayConfig
Day.config = {
  name = "Dusty Shed",
  -- reader = utils.read_lines,  -- default: read_lines
  -- OR use per-part readers:
  -- readers = {
  --   part1 = utils.read_lines,
  --   part2 = utils.read_file,
  -- },
  expected = {
    part1 = 186276,
    part2 = 193050,
  },
}

local function parse_input(lines)
  return lines
end

-- Part 1 solution
function Day.part1(data, is_test)
  -- Implement part 1 here
  local parsed = parse_input(data)
  local appearences = {}
  for i, line in ipairs(parsed) do
    appearences[line] = (appearences[line] or 0) + 1
  end

  -- Get top 3
  local top3 = {}
  for line, count in pairs(appearences) do
    table.insert(top3, { line = line, count = count })
  end
  table.sort(top3, function(a, b) return a.count > b.count end)
      
  return top3[1].line * top3[2].line * top3[3].line
end

-- Part 2 solution
function Day.part2(data, is_test)
  -- Implement part 2 here
  local parsed = parse_input(data)
  local appearences = {}
  for i, line in ipairs(parsed) do
    appearences[line] = (appearences[line] or 0) + 1
  end

  -- Get top 3
  local top3 = {}
  for line, count in pairs(appearences) do
    table.insert(top3, { line = line, count = count })
  end
  table.sort(top3, function(a, b) return a.count < b.count end)
      
  return top3[1].line * top3[2].line * top3[3].line
end

return require("lib.runner").run(Day)

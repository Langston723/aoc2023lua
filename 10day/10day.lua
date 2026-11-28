local input = require("lib.input")
local M = require("lib.matrix")

local lines = input.lines("10day/example.txt")

local grid = {}
for _, line in ipairs(lines) do
   local row = {}
   for char in string.gmatch(line, ".") do
      row[#row + 1] = char
   end
   grid[#grid + 1] = row
end

--M.printGrid(grid)

local start = {}
for r, c, val in M.each(grid) do
   if val == "S" then
      start = { row = r, col = c }
   end
end

print(start.row, start.col)

-- what are the travel rules?
local pipes = {
   ["|"] = { { 1, 0 }, { -1, 0 } },
   ["-"] = { { 0, 1 }, { 0, -1 } },
   ["L"] = { { -1, 0 }, { 0, 1 } },
   ["J"] = { { -1, 0 }, { 0, -1 } },
   ["7"] = { { 1, 0 }, { 0, -1 } },
   ["F"] = { { 1, 0 }, { 0, 1 } },
}

-- what pipe is the starting point?
local start_dirs = {}
for _, pos in ipairs(M.neighbors(start.row, start.col, #grid, #grid[1])) do
   local dr = pos[1] - start.row
   local dc = pos[2] - start.col
   local back = { -dr, -dc }
   local val = grid[pos[1]][pos[2]]
   local dirs = pipes[val]
   if dirs then
      if dirs[1][1] == back[1] and dirs[1][2] == back[2] then
         table.insert(start_dirs, { dr, dc })
      elseif dirs[2][1] == back[1] and dirs[2][2] == back[2] then
         table.insert(start_dirs, { dr, dc })
      end
   end
end

for _, dir in ipairs(start_dirs) do
   print(dir[1], dir[2])
end

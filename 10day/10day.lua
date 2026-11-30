local input = require("lib.input")
local M = require("lib.matrix")

local lines = input.lines("10day/real.txt")

-- create the grid
local grid = {}
for _, line in ipairs(lines) do
   local row = {}
   for char in string.gmatch(line, ".") do
      row[#row + 1] = char
   end
   grid[#grid + 1] = row
end

-- find the start
local start = {}
for r, c, val in M.each(grid) do
   if val == "S" then
      start = { row = r, col = c }
   end
end

local pipes = {
   ["|"] = { { 1, 0 }, { -1, 0 } },
   ["-"] = { { 0, 1 }, { 0, -1 } },
   ["L"] = { { -1, 0 }, { 0, 1 } },
   ["J"] = { { -1, 0 }, { 0, -1 } },
   ["7"] = { { 1, 0 }, { 0, -1 } },
   ["F"] = { { 1, 0 }, { 0, 1 } },
}

-- what pipe is the starting point?
-- or more importantly, which two directions can we go?
local start_dirs = {}
for _, pos in ipairs(M.neighbors(start.row, start.col, #grid, #grid[1])) do
   local dr, dc = pos[1] - start.row, pos[2] - start.col
   local dirs = pipes[grid[pos[1]][pos[2]]]
   -- stylua: ignore
   if dirs and (
      (dirs[1][1] == -dr and dirs[1][2] == -dc) or
      (dirs[2][1] == -dr and dirs[2][2] == -dc)
   ) then
      table.insert(start_dirs, { dr, dc })
   end
end

-- keep track of steps
-- go one direction
-- until returning to the start
-- check each new location, backwards? or forwards!

assert(#start_dirs == 2, "Not a true loop?")

local distance = 0
local r, c = start.row, start.col
local dir = start_dirs[1]

-- keep track of vertices for part 2
local vertices = { { r = start.row, c = start.col } }

while true do
   distance = distance + 1
   r = r + dir[1]
   c = c + dir[2]

   if r == start.row and c == start.col then
      break
   end

   -- part 2
   local val = grid[r][c]
   if val == "L" or val == "J" or val == "7" or val == "F" then
      table.insert(vertices, { r = r, c = c })
   end

   local dirs = pipes[grid[r][c]]
   -- forwards!
   dir = (dirs[1][1] == -dir[1] and dirs[1][2] == -dir[2]) and dirs[2] or dirs[1]
end

-- devide by 2, round up
local result = math.floor(distance // 2 + 0.5)
print("Part 1 = " .. result)

-- Part 2
-- Shoelace formula
local sum = 0
for i = 1, #vertices do
   local curr = vertices[i]
   local next = vertices[(i % #vertices) + 1]
   sum = sum + (curr.r * next.c) - (next.r * curr.c)
end

local area = math.floor(math.abs(sum) * 0.5)
-- Pick's theorem
local result2 = area - result + 1

print("Part 2 = " .. result2)

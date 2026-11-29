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

-- keep track of steps
-- go one direction
-- until returning to the start
-- check each new location, backwards? or forwards!

assert(#start_dirs == 2, "Not a true loop?")

local distance = 0
local prev = { row = start.row, col = start.col, dir = start_dirs[1] }
while true do
   distance = distance + 1
   local nr, nc = prev.row + prev.dir[1], prev.col + prev.dir[2]

   -- start?
   if nr == start.row and nc == start.col then
      break
   end

   local val = grid[nr][nc]
   local dirs = pipes[val]
   local curr = { row = nr, col = nc, dir = nil }
   -- forwards!
   for _, dir in ipairs(dirs) do
      if nr + dir[1] ~= prev.row or nc + dir[2] ~= prev.col then
         curr.dir = dir
      end
   end

   assert(curr.dir, "no move no good")

   prev = curr
end

-- devide by 2, round up
local result = math.floor(distance // 2 + 0.5)
print("Part 1 = " .. result)

local input = require("lib.input")
local lines = input.lines("09day/real.txt")

local function is_same(t)
   local first = t[1]
   for _, val in ipairs(t) do
      if val ~= first then
         return false
      end
   end
   return true
end

-- Part 1 = sum of the next values
local sum = 0

for _, line in ipairs(lines) do
   local m = {}

   local first = {}
   for num in line:gmatch("-?%d+") do
      first[#first + 1] = tonumber(num)
   end

   m[1] = first

   while true do
      local current = m[#m]
      local next = {}

      for i, num in ipairs(current) do
         if current[i - 1] then
            next[#next + 1] = num - current[i - 1]
         end
      end

      m[#m + 1] = next

      if is_same(next) then
         break
      end
   end

   -- extrapolate
   local current_sum = 0
   for i = #m, 1, -1 do
      current_sum = current_sum + m[i][#m[i]]
   end
   sum = sum + current_sum
end

print("Part 1 = " .. sum)

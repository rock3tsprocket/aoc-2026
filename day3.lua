--[[
Copyright 2026 rock3tsprocket

Redistribution and use in source and binary forms, with or without modification,
are permitted provided that the following conditions are met:

1. Redistributions of source code must retain the above copyright notice, this
list of conditions and the following disclaimer.

2. Redistributions in binary form must reproduce the above copyright notice,
this list of conditions and the following disclaimer in the documentation
and/or other materials provided with the distribution.

3. Neither the name of the copyright holder nor the names of its contributors
may be used to endorse or promote products derived from this software without
specific prior written permission.

THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS" AND
ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED
WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE FOR
ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES
(INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES;
LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON
ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
(INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS
SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
]]

if not arg[1] then
    io.stderr:write("Error: No input file specified\n")
    return 1
end

string.totable = function(str, delimiter)
    result = {}
    last_end = 1
    for i=1,#str do
        result[i] = str:sub(i, i)
    end
    return result
end

string.split = function(str, delimiter)
    result = {str}
    last_end = 1
    for i=1,#str do
        if str:sub(i, i+#delimiter-1) == delimiter then
            result[#result] = str:sub(last_end, i-1)
            last_end = i+#delimiter
            result[#result+1] = str:sub(last_end)
        end
    end
    return result
end

table.contains = function(tbl, value, start)
    start = start or 1
    for i=start,#tbl do
        if tbl[i] == value then
            return i
        end
    end
    return false
end

table.count = function(tbl, value, start)
    start = start or 1
    count = 0
    for i=start,#tbl do
        if tbl[i] == value then
            count = count + 1
        end
    end
    return count
end

input_file = assert(io.open(arg[1], "r"))
input = { assert(input_file:read("l")) }
length = 1
while input[length] do
    input[length+1] = input_file:read("l")
    length = length+1
end
length = nil
input_file:close()
input_file = nil -- who's the garbage collector now?

while input[#input] == "" do
    input[#input] = nil
end

for i=1,#input do
    input[i] = input[i]:totable()
end

square_count = 0
for y=1,#input do
    for x=1,#input[1] do
        sqr = 0
        for sqr=1,#input[1]-math.max(x, y) do
            if table.count({input[y][x], input[y][x+sqr],
                               input[y+sqr][x], input[y+sqr][x+sqr]}, "#") == 4 then
                square_count = square_count + 1
            end
        end
    end
end

print("Part 1:")
print("There are "..square_count.." squares in the forest")
print("")

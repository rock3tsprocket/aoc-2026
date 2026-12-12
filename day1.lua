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
input = assert(input_file:read("a"))
input_file:close()
input_file = nil -- who's the garbage collector now?

input = input:split("\n")

while input[#input] == "" do
    input[#input] = nil
end

unique_stuff = {}

for i=1,#input do
    if not table.contains(unique_stuff, input[i]) then
        unique_stuff[#unique_stuff+1] = input[i]
    end
end

for i=1,#unique_stuff do
    thing = unique_stuff[i]
    unique_stuff[i] = {thing, table.count(input, thing)}
end

-- Part 1
most_common = {{0, 0}, {0, 0}, {0, 0}}
for i=1,3 do
    for j=1,#unique_stuff do
        if unique_stuff[j][2] > most_common[i][2] then
            most_common[i] = unique_stuff[j]
        end
    end

    j = 1
    while j < #unique_stuff do
        if unique_stuff[j][1] == most_common[i][1] then
            table.remove(unique_stuff, j)
        end
        j = j + 1
    end
end

print("Part 1:")
print(string.format("The most common value is: %d", most_common[1][1]))
print(string.format("The second most common value is: %d", most_common[2][1]))
print(string.format("The third most common value is: %d", most_common[3][1]))

print("Their product is "..most_common[1][1]*most_common[2][1]*most_common[3][1])
print("")

-- Part 2
least_common = {{0, 9999}, {0, 9999}, {0, 9999}}
for i=1,3 do
    for j=1,#unique_stuff do
        if unique_stuff[j][2] < least_common[i][2] then
            least_common[i] = unique_stuff[j]
        end
    end

    j = 1
    while j < #unique_stuff do
        if unique_stuff[j][1] == least_common[i][1] then
            table.remove(unique_stuff, j)
        end
        j = j + 1
    end
end

print("Part 2:")
print(string.format("The least common value is: %d", least_common[1][1]))
print(string.format("The second least common value is: %d", least_common[2][1]))
print(string.format("The third least common value is: %d", least_common[3][1]))
print("Their product is "..least_common[1][1]*least_common[2][1]*least_common[3][1])
